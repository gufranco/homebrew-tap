# frozen_string_literal: true

require "json"
require "yaml"
require "test_helper"

class RepositoryTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__).freeze
  READMES = ["README.md", "README.ja.md", "README.zh-Hans.md", "README.zh-HK.md"].freeze
  RUNS_A_DAY = 3
  HARDEN_RUNNER = "step-security/harden-runner@"
  FROZEN = "# frozen_string_literal: true\n"
  WORKFLOW_TRIGGERS = true
  CORE_REMOTE = "https://github.com/Homebrew/homebrew-core"
  CORE_TAP_PATH = "/opt/homebrew/Library/Taps/homebrew/homebrew-core"
  FORBIDDEN_CASK_STANZA = /^\s*(?:container nested:|verified:|version :latest|sha256 :no_check)/
  PACKAGE_ROW = /^\| \[([^\]]+)\]\([^)]+\) \| (formula|cask) \|/
  PACKAGE_COUNTS = /^\d+\D.*formula.*$/
  LIVECHECK_PLAIN_URL = Regexp.new('livecheck do\s+url "http:').freeze

  def test_every_formula_and_cask_is_listed_in_every_readme
    # Arrange
    names = definitions("Formula") + definitions("Casks")

    # Act
    missing = READMES.flat_map do |readme|
      text = File.read(File.join(ROOT, readme))
      names.reject { |name| text.include?("[#{name}](") }.map { |name| "#{readme}: #{name}" }
    end

    # Assert
    assert_equal [], missing
  end

  def test_every_readme_lists_each_package_once_with_its_type
    # Arrange
    packages = definitions("Formula").map { |name| [name, "formula"] } +
               definitions("Casks").map { |name| [name, "cask"] }

    # Act
    listed = READMES.map { |readme| categories(readme).flatten(1).sort }

    # Assert
    assert_equal [packages.sort] * READMES.size, listed
  end

  def test_every_readme_groups_the_packages_into_the_same_categories
    # Arrange
    english = categories("README.md")

    # Act
    translated = READMES.drop(1).map { |readme| categories(readme) }

    # Assert
    refute_empty english
    assert_equal [english] * translated.size, translated
  end

  def test_every_readme_states_how_many_formulae_and_casks_there_are
    # Arrange
    counts = [definitions("Formula").size, definitions("Casks").size].map(&:to_s)

    # Act
    stated = READMES.map { |readme| File.read(File.join(ROOT, readme))[PACKAGE_COUNTS].scan(/\d+/) }

    # Assert
    assert_equal [counts] * READMES.size, stated
  end

  def test_every_third_party_formula_has_a_scheduled_version_check
    # Arrange
    commands = run_commands("update-casks.yml")
    third_party = definitions("Formula").reject do |name|
      source = File.read(File.join(ROOT, "Formula", "#{name}.rb"))
      source.include?(%Q(  homepage "https://github.com/gufranco/#{name}"\n))
    end

    # Act
    unchecked = third_party.reject { |name| commands.any? { |run| run.include?("gufranco/tap/#{name}") } }

    # Assert
    assert_equal [], unchecked
  end

  def test_dependabot_checks_every_weekday_because_it_ignores_cron_schedules
    # Arrange
    updates = YAML.load_file(File.join(ROOT, ".github", "dependabot.yml"))["updates"]

    # Act
    schedules = updates.map { |update| update["schedule"] }

    # Assert
    assert_equal 2, schedules.size
    assert_equal [{ "interval" => "daily", "time" => "05:00" }] * 2, schedules
  end

  def test_every_schedule_runs_three_times_a_day
    # Arrange
    scheduled = workflow_files.flat_map do |file|
      triggers = workflow(file)[WORKFLOW_TRIGGERS]
      triggers.is_a?(Hash) ? Array(triggers["schedule"]) : []
    end
    crons = scheduled.map { |entry| entry["cron"] } + renovate["schedule"]

    # Act
    off_schedule = crons.reject { |cron| cron.split[1].split(",").size == RUNS_A_DAY }

    # Assert
    refute_empty crons
    assert_equal [], off_schedule
  end

  def test_renovate_leaves_gems_actions_and_formulae_to_their_own_updaters
    # Arrange
    action_rule = { "matchManagers" => ["github-actions"], "matchDepTypes" => ["action"], "enabled" => false }

    # Act
    config = renovate

    # Assert
    assert_equal ["github-actions", "ruby-version"], config["enabledManagers"].sort
    assert_includes config["packageRules"], action_rule
    assert_equal false, config["dependencyDashboard"]
  end

  def test_every_job_has_a_timeout_and_hardens_the_runner_first
    # Arrange
    jobs = workflow_files.flat_map { |file| workflow(file)["jobs"].map { |name, job| ["#{file}:#{name}", job] } }

    # Act
    unbounded = jobs.reject do |_label, job|
      job["timeout-minutes"] && job["steps"].first["uses"].to_s.start_with?(HARDEN_RUNNER)
    end

    # Assert
    assert_equal [], unbounded.map(&:first)
  end

  def test_the_bot_merge_waits_for_every_pull_request_workflow
    # Arrange
    watched = workflow("bot-merge.yml")[WORKFLOW_TRIGGERS]["workflow_run"]["workflows"]
    on_pull_request = workflow_files.map { |file| workflow(file) }
                                    .select { |spec| spec[WORKFLOW_TRIGGERS].key?("pull_request") }
                                    .map { |spec| spec["name"] }

    # Act
    unwatched = on_pull_request - watched

    # Assert
    refute_empty watched
    assert_equal [], unwatched
  end

  def test_the_sweep_follows_every_workflow_that_runs_on_main
    # Arrange
    spec = workflow("bot-merge.yml")
    watched = spec[WORKFLOW_TRIGGERS]["workflow_run"]["workflows"]
    others = workflow_files.map { |file| workflow(file)["name"] } - [spec["name"]]

    # Act
    commands = run_commands("bot-merge.yml")

    # Assert
    assert_equal others.sort, watched.sort
    assert_equal 1, commands.count("bundle exec rake main:retry")
  end

  def test_the_sweep_tells_each_retry_which_event_started_it
    # Arrange
    steps = workflow("bot-merge.yml")["jobs"].values.flat_map { |job| job["steps"] }

    # Act
    events = steps.select { |step| step["run"].to_s.end_with?(":retry") }.map { |step| step["env"]["EVENT"] }

    # Assert
    assert_equal ["${{ github.event_name }}"] * 2, events
  end

  def test_no_cask_declares_a_nested_container_a_verified_url_or_an_unpinned_download
    # Arrange
    files = Dir[File.join(ROOT, "Casks", "*.rb")]

    # Act
    offending = files.select { |file| File.read(file).match?(FORBIDDEN_CASK_STANZA) }

    # Assert
    refute_empty files
    assert_equal [], offending.map { |file| File.basename(file) }
  end

  def test_the_audit_leaves_a_newer_upstream_version_to_the_scheduled_bump
    # Arrange
    rakefile = File.read(File.join(ROOT, "Rakefile"))

    # Act
    skipped = rakefile[/AUDIT_SKIPS = (\[.*?\])/, 1]

    # Assert
    assert_equal '["livecheck_version", "livecheck_https_availability"]', skipped
  end

  def test_a_pull_request_audits_only_the_formulae_and_casks_it_changes
    # Arrange
    steps = workflow("upstream.yml")["jobs"].values.flat_map { |job| job["steps"] }

    # Act
    audits = steps.select { |step| step["run"] == "bundle exec rake audit" }

    # Assert
    assert_equal [{ "AUDIT_BASE" => "${{ github.event.pull_request.base.sha }}" }], audits.map { |step| step["env"] }
  end

  def test_homebrew_core_is_cloned_shallow_before_the_cask_bump
    # Arrange
    commands = run_commands("update-casks.yml")

    # Act
    clones = commands.each_index.select { |index| commands[index].include?(CORE_REMOTE) }
    bumps = commands.each_index.select { |index| commands[index].include?("brew bump --cask") }

    # Assert
    assert_equal 1, clones.size
    assert_equal 1, bumps.size
    assert_operator clones.first, :<, bumps.first
    assert_equal ["git", "clone", "--depth=1", CORE_REMOTE, CORE_TAP_PATH], commands[clones.first].split
  end

  def test_the_formula_bumps_run_even_when_the_cask_bump_fails
    # Arrange
    steps = workflow("update-casks.yml")["jobs"].values.flat_map { |job| job["steps"] }
    condition = "${{ !cancelled() && steps.homebrew-core.outcome == 'success' }}"

    # Act
    bumps = steps.select { |step| step["run"].to_s.start_with?("brew bump --formula") }
    clone = steps.find { |step| step["id"] == "homebrew-core" }

    # Assert
    assert_equal [condition] * 2, bumps.map { |step| step["if"] }
    assert_includes clone["run"], CORE_REMOTE
  end

  def test_every_cask_livecheck_reads_an_https_url
    # Arrange
    files = Dir[File.join(ROOT, "Casks", "*.rb")]

    # Act
    plain = files.select { |file| File.read(file).match?(LIVECHECK_PLAIN_URL) }

    # Assert
    refute_empty files
    assert_equal [], plain.map { |file| File.basename(file) }
  end

  def test_every_formula_and_cask_starts_with_frozen_string_literal
    # Arrange
    files = Dir[File.join(ROOT, "{Formula,Casks}", "*.rb")]

    # Act
    unfrozen = files.reject { |file| File.read(file).start_with?(FROZEN) }

    # Assert
    refute_empty files
    assert_equal [], unfrozen
  end

  private

  def definitions(folder)
    Dir[File.join(ROOT, folder, "*.rb")].map { |file| File.basename(file, ".rb") }
  end

  def categories(readme)
    sections = File.read(File.join(ROOT, readme)).split(/^### /)
    sections.map { |section| section.scan(PACKAGE_ROW) }.reject(&:empty?)
  end

  def workflow_files
    Dir[File.join(ROOT, ".github", "workflows", "*.yml")].map { |file| File.basename(file) }
  end

  def workflow(file)
    YAML.load_file(File.join(ROOT, ".github", "workflows", file))
  end

  def renovate
    JSON.parse(File.read(File.join(ROOT, "renovate.json")))
  end

  def run_commands(file)
    workflow(file)["jobs"].values.flat_map { |job| job["steps"] }.filter_map { |step| step["run"] }
  end
end
