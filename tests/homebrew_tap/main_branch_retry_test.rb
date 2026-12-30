# frozen_string_literal: true

require "stringio"
require "test_helper"
require "support/github_fixture"
require "homebrew_tap/github_cli"
require "homebrew_tap/main_branch_retry"

class MainBranchRetryTest < Minitest::Test
  PARALLEL_RETRIES = 10
  NOTHING = "no workflow on main was left without a runner\n"

  def setup
    @github = GitHubFixture.new
    @out = StringIO.new
  end

  def teardown
    @github.remove
  end

  def test_reruns_the_latest_run_of_each_workflow_no_runner_picked_up
    # Arrange
    checks = @github.main_run("ci", jobs: ["success", "cancelled"])
    bump = @github.main_run("update-casks", jobs: ["cancelled"], event: "schedule")

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [bump, checks], @github.reruns
    assert_equal "reran the cancelled jobs of run #{bump} for update-casks on main\n" \
                 "reran the cancelled jobs of run #{checks} for ci on main\n", @out.string
  end

  def test_leaves_a_run_a_newer_run_of_the_same_workflow_replaced
    # Arrange
    @github.main_run("ci", jobs: ["cancelled"])
    @github.main_run("ci", jobs: ["success"], conclusion: "success")

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [], @github.reruns
    assert_equal NOTHING, @out.string
  end

  def test_leaves_a_run_with_a_real_failure_for_a_person_to_read
    # Arrange
    @github.main_run("ci", jobs: ["cancelled", "failure"])

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [], @github.reruns
    assert_equal NOTHING, @out.string
  end

  def test_leaves_a_run_a_person_or_a_newer_push_cancelled
    # Arrange
    @github.main_run("ci", jobs: ["cancelled"], conclusion: "cancelled")

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [], @github.reruns
    assert_equal NOTHING, @out.string
  end

  def test_ignores_a_pull_request_from_a_fork_whose_branch_is_also_named_main
    # Arrange
    run = @github.main_run("ci", jobs: ["cancelled"])
    @github.main_run("ci", jobs: ["cancelled"], event: "pull_request")

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [run], @github.reruns
  end

  def test_stops_with_a_warning_after_the_last_attempt
    # Arrange
    run = @github.main_run("upstream", jobs: ["cancelled"], attempt: HomebrewTap::RunRetry::MAX_ATTEMPTS)

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [], @github.reruns
    assert_equal "::warning::run #{run} of upstream on main was cancelled on all 10 attempts\n", @out.string
  end

  def test_parallel_identical_retries_rerun_exactly_once
    # Arrange
    run = @github.main_run("ci", jobs: ["cancelled"])
    outs = Array.new(PARALLEL_RETRIES) { StringIO.new }

    # Act
    outs.map { |out| Thread.new { retrier(out).retry_cancelled } }.each(&:join)

    # Assert
    allowed = ["reran the cancelled jobs of run #{run} for ci on main\n",
               "run #{run} of ci on main is already running again\n", NOTHING]
    assert_equal [run], @github.reruns
    assert_equal [], outs.map(&:string) - allowed
    assert_equal 1, outs.count { |out| out.string.start_with?("reran") }
  end

  def test_a_second_retry_of_the_same_run_changes_nothing
    # Arrange
    run = @github.main_run("ci", jobs: ["cancelled"])
    retrier(StringIO.new).retry_cancelled

    # Act
    retrier.retry_cancelled

    # Assert
    assert_equal [run], @github.reruns
    assert_equal({ "attempt" => 2, "status" => "queued" }, @github.run_state(run))
    assert_equal NOTHING, @out.string
  end

  def test_rejects_a_repository_that_is_not_owner_and_name
    # Arrange
    repo = Faker::Internet.slug(glue: "-")

    # Act
    error = assert_raises(HomebrewTap::Error) { retrier(repo:) }

    # Assert
    assert_equal "repository #{repo} is not owner/name", error.message
  end

  private

  def retrier(out = @out, repo: @github.repo)
    HomebrewTap::MainBranchRetry.new(repo:, github: HomebrewTap::GitHubCli.new(command: @github.command), out:,
                                        event: "schedule")
  end
end
