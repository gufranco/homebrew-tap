# frozen_string_literal: true

require "json"
require_relative "error"

module HomebrewTap
  class RunRetry
    PROMPT_ATTEMPTS = 3
    MAX_ATTEMPTS = 10
    PROMPT_EVENT = "workflow_run"

    def initialize(repo:, github:, out:, event:)
      @repo = repo
      @github = github
      @out = out
      @limit = (event == PROMPT_EVENT) ? PROMPT_ATTEMPTS : MAX_ATTEMPTS
      freeze
    end

    def rerun(run, subject:)
      found = view(run)
      return already_running(run, subject) if running?(found)

      attempt = found["attempt"]
      return start(run, subject) if attempt < @limit
      return left_to_schedule(run, subject, attempt) if attempt < MAX_ATTEMPTS

      @out.puts("::warning::run #{run} of #{subject} was cancelled on all #{attempt} attempts")
    end

    private

    def start(run, subject)
      @github.run("run", "rerun", run, "--repo", @repo, "--failed")
      @out.puts("reran the cancelled jobs of run #{run} for #{subject}")
    rescue Error
      raise unless running?(view(run))

      already_running(run, subject)
    end

    def left_to_schedule(run, subject, attempt)
      @out.puts("run #{run} of #{subject} waits for the scheduled sweep after #{attempt} attempts")
    end

    def already_running(run, subject)
      @out.puts("run #{run} of #{subject} is already running again")
    end

    def view(run)
      JSON.parse(@github.run("run", "view", run, "--repo", @repo, "--json", "attempt,status"))
    end

    def running?(found)
      found["status"] != "completed"
    end
  end
end
