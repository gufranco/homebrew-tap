# frozen_string_literal: true

require "json"
require_relative "error"

module HomebrewTap
  class RunRetry
    MAX_ATTEMPTS = 3

    def initialize(repo:, github:, out:)
      @repo = repo
      @github = github
      @out = out
      freeze
    end

    def rerun(run, subject:)
      found = view(run)
      return already_running(run, subject) if running?(found)
      return start(run, subject) if found["attempt"] < MAX_ATTEMPTS

      @out.puts("::warning::run #{run} of #{subject} was cancelled on all #{MAX_ATTEMPTS} attempts")
    end

    private

    def start(run, subject)
      @github.run("run", "rerun", run, "--repo", @repo, "--failed")
      @out.puts("reran the cancelled jobs of run #{run} for #{subject}")
    rescue Error
      raise unless running?(view(run))

      already_running(run, subject)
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
