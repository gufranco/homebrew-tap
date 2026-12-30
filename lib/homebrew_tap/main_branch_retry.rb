# frozen_string_literal: true

require "json"
require_relative "error"
require_relative "pull_request_merge"
require_relative "run_retry"

module HomebrewTap
  class MainBranchRetry
    BRANCH = "main"
    RUNS_LIMIT = "100"
    FIELDS = "databaseId,workflowName,event,conclusion"
    PULL_REQUEST = "pull_request"
    FAILED = "failure"
    CANCELLED = "cancelled"

    def initialize(repo:, github:, out:, event:)
      raise Error, "repository #{repo} is not owner/name" unless PullRequestMerge::REPO.match?(repo)

      @repo = repo
      @github = github
      @out = out
      @retry = RunRetry.new(repo:, github:, out:, event:)
      freeze
    end

    def retry_cancelled
      listed = @github.run("run", "list", "--repo", @repo, "--branch", BRANCH,
                           "--limit", RUNS_LIMIT, "--json", FIELDS)
      latest = JSON.parse(listed).reject { |run| run["event"] == PULL_REQUEST }.uniq { |run| run["workflowName"] }
      stopped = latest.select do |run|
        next false if run["conclusion"] != FAILED

        viewed = @github.run("run", "view", run["databaseId"].to_s, "--repo", @repo, "--json", "jobs")
        conclusions = JSON.parse(viewed)["jobs"].map { |job| job["conclusion"] }
        conclusions.include?(CANCELLED) && conclusions.none?(FAILED)
      end
      @out.puts("no workflow on #{BRANCH} was left without a runner") if stopped.empty?
      stopped.each do |run|
        @retry.rerun(run["databaseId"].to_s, subject: "#{run["workflowName"]} on #{BRANCH}")
      end
    end
  end
end
