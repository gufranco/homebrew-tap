# frozen_string_literal: true

require "stringio"
require "test_helper"
require "support/github_fixture"
require "homebrew_tap/github_cli"
require "homebrew_tap/run_retry"

class RunRetryTest < Minitest::Test
  def setup
    @github = GitHubFixture.new
    @out = StringIO.new
    @subject = Faker::Internet.slug(glue: "-")
  end

  def teardown
    @github.remove
  end

  def test_names_the_subject_of_the_run_it_reruns
    # Arrange
    run = @github.workflow_run

    # Act
    retrier.rerun(run, subject: @subject)

    # Assert
    assert_equal [run], @github.reruns
    assert_equal "reran the cancelled jobs of run #{run} for #{@subject}\n", @out.string
  end

  def test_leaves_a_run_on_its_last_attempt_with_a_warning
    # Arrange
    run = @github.workflow_run(attempt: 3)

    # Act
    retrier.rerun(run, subject: @subject)

    # Assert
    assert_equal [], @github.reruns
    assert_equal "::warning::run #{run} of #{@subject} was cancelled on all 3 attempts\n", @out.string
  end

  private

  def retrier
    HomebrewTap::RunRetry.new(repo: @github.repo, github: HomebrewTap::GitHubCli.new(command: @github.command),
                              out:  @out)
  end
end
