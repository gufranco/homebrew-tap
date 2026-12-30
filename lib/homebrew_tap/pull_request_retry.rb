# frozen_string_literal: true

require "json"
require_relative "error"
require_relative "pull_request_merge"
require_relative "run_retry"

module HomebrewTap
  class PullRequestRetry
    CANCELLED = "CANCELLED"
    FIELDS = "number,author,statusCheckRollup,isCrossRepository"
    RUN_ID = %r{/actions/runs/(\d+)/}

    def initialize(repo:, github:, out:, event:)
      raise Error, "repository #{repo} is not owner/name" unless PullRequestMerge::REPO.match?(repo)

      @repo = repo
      @github = github
      @out = out
      @retry = RunRetry.new(repo:, github:, out:, event:)
      freeze
    end

    def retry_cancelled
      listed = @github.run("pr", "list", "--repo", @repo, "--state", "open",
                           "--limit", PullRequestMerge::OPEN_PULLS_LIMIT, "--json", FIELDS)
      pulls = JSON.parse(listed).select do |pull|
        pull["isCrossRepository"] == false && PullRequestMerge::BOTS.include?(pull["author"]["login"])
      end
      @out.puts("no open bot pull requests") if pulls.empty?
      pulls.each do |pull|
        number = pull["number"]
        runs = pull["statusCheckRollup"].select { |check| check["conclusion"] == CANCELLED }
                                        .filter_map { |check| check["detailsUrl"].to_s[RUN_ID, 1] }
                                        .uniq
        @out.puts("pull request #{number} has no cancelled checks") if runs.empty?
        runs.each { |run| @retry.rerun(run, subject: "pull request #{number}") }
      end
    end
  end
end
