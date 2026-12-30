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

  def test_a_scheduled_sweep_reruns_a_run_the_prompt_sweep_gave_up_on
    # Arrange
    run = @github.workflow_run(attempt: 9)

    # Act
    retrier.rerun(run, subject: @subject)

    # Assert
    assert_equal [run], @github.reruns
    assert_equal({ "attempt" => 10, "status" => "queued" }, @github.run_state(run))
  end

  def test_a_prompt_sweep_reruns_a_run_before_its_third_attempt
    # Arrange
    run = @github.workflow_run(attempt: 2)

    # Act
    retrier(event: "workflow_run").rerun(run, subject: @subject)

    # Assert
    assert_equal [run], @github.reruns
  end

  def test_a_prompt_sweep_leaves_a_run_on_its_third_attempt_to_the_schedule
    # Arrange
    run = @github.workflow_run(attempt: 3)

    # Act
    retrier(event: "workflow_run").rerun(run, subject: @subject)

    # Assert
    assert_equal [], @github.reruns
    assert_equal "run #{run} of #{@subject} waits for the scheduled sweep after 3 attempts\n", @out.string
  end

  def test_leaves_a_run_on_its_last_attempt_with_a_warning
    # Arrange
    run = @github.workflow_run(attempt: 10)

    # Act
    retrier.rerun(run, subject: @subject)

    # Assert
    assert_equal [], @github.reruns
    assert_equal "::warning::run #{run} of #{@subject} was cancelled on all 10 attempts\n", @out.string
  end

  private

  def retrier(event: "schedule")
    HomebrewTap::RunRetry.new(repo: @github.repo, github: HomebrewTap::GitHubCli.new(command: @github.command),
                              out:  @out, event:)
  end
end
