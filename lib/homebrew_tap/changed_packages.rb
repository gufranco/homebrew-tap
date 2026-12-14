# frozen_string_literal: true

require_relative "error"
require_relative "git"

module HomebrewTap
  class ChangedPackages
    KINDS = {
      "--formula" => %r{\AFormula/([^/]+)\.rb\z},
      "--cask"    => %r{\ACasks/([^/]+)\.rb\z},
    }.freeze
    DIRECTORIES = ["Formula", "Casks"].freeze
    COMMIT = /\A\h{40}\z/

    def initialize(repo_dir:, tap:)
      @git = Git.new(dir: repo_dir)
      @tap = tap
      freeze
    end

    def audit_targets(base)
      raise Error, "the audit base must be a full commit SHA, got: #{base}" unless COMMIT.match?(base)

      paths = @git.run("diff", "--name-only", "--diff-filter=d", base, "HEAD", "--", *DIRECTORIES).lines(chomp: true)
      KINDS.filter_map do |flag, pattern|
        names = paths.filter_map { |path| path[pattern, 1] }
        [flag, *names.map { |name| "#{@tap}/#{name}" }] unless names.empty?
      end
    end
  end
end
