# frozen_string_literal: true

require "test_helper"
require "support/git_fixture"
require "homebrew_tap/changed_packages"

class ChangedPackagesTest < Minitest::Test
  TAP = "gufranco/tap"

  def setup
    @formula = Faker::Internet.slug(glue: "-")
    @git = GitFixture.new(formula: @formula, text: Faker::Lorem.paragraph)
    @workspace = @git.clone("workspace")
    @base = @git.head(@workspace)
  end

  def teardown
    @git.remove
  end

  def test_names_each_formula_and_cask_the_change_adds_or_edits
    # Arrange
    cask = Faker::Internet.slug(glue: "-")
    @git.commit_locally(@workspace, "Formula/#{@formula}.rb", Faker::Lorem.paragraph, "chore: edit the formula")
    @git.commit_locally(@workspace, "Casks/#{cask}.rb", Faker::Lorem.paragraph, "feat: add a cask")

    # Act
    targets = packages.audit_targets(@base)

    # Assert
    assert_equal [["--formula", "#{TAP}/#{@formula}"], ["--cask", "#{TAP}/#{cask}"]], targets
  end

  def test_names_nothing_when_the_change_only_deletes_or_touches_other_files
    # Arrange
    @git.commit_locally(@workspace, "README.md", Faker::Lorem.paragraph, "docs: describe the tap")
    @git.commit_locally(@workspace, "Casks/notes.txt", Faker::Lorem.paragraph, "docs: note a cask")
    @git.remove_locally(@workspace, "Formula/#{@formula}.rb", "chore: drop the formula")

    # Act
    targets = packages.audit_targets(@base)

    # Assert
    assert_equal [], targets
  end

  def test_rejects_a_base_that_is_not_a_full_commit
    # Arrange
    base = @base[0, 8]

    # Act
    error = assert_raises(HomebrewTap::Error) { packages.audit_targets(base) }

    # Assert
    assert_equal "the audit base must be a full commit SHA, got: #{base}", error.message
  end

  private

  def packages
    HomebrewTap::ChangedPackages.new(repo_dir: @workspace, tap: TAP)
  end
end
