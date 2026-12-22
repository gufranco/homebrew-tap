# frozen_string_literal: true

require "json"

class FakeGh
  ALREADY_MERGED = "GraphQL: Pull Request is already merged (mergePullRequest)"

  def initialize(state_path)
    @state_path = state_path
  end

  def call(args)
    File.open(@state_path, File::RDWR) do |file|
      file.flock(File::LOCK_EX)
      state = JSON.parse(file.read)
      code = case args.first(2)
      in ["pr", "list"] then list(state, flags(args.drop(2)))
      in ["pr", "view"] then view(state, args[2])
      in ["pr", "merge"] then merge(state, args[2], flags(args.drop(3)))
      in ["run", "list"]
        options = flags(args.drop(2))
        runs = state["runs"].values.select { |run| run["headBranch"] == options["--branch"] }
        puts(JSON.generate(runs.last(options["--limit"].to_i).reverse
                               .map { |run| run.slice(*options["--json"].split(",")) }))
        0
      in ["run", "view"]
        puts(JSON.generate(state["runs"].fetch(args[2]).slice(*flags(args.drop(3))["--json"].split(","))))
        0
      in ["run", "rerun"] then rerun(state, args[2])
      else
        warn("unknown command: #{args.join(" ")}")
        2
      end
      file.rewind
      file.truncate(0)
      file.write(JSON.generate(state))
      code
    end
  end

  private

  def flags(args)
    args.slice_before { |arg| arg.start_with?("--") }.to_h { |name, value = true| [name, value] }
  end

  def list(state, options)
    fields = options["--json"].split(",")
    head = options["--head"]
    pulls = state["pulls"].select do |pull|
      (head.nil? || pull["headRefName"] == head) && pull["state"] == options["--state"].upcase
    end
    puts(JSON.generate(pulls.map { |pull| pull.slice(*fields) }))
    0
  end

  def view(state, number)
    puts(JSON.generate(pull(state, number).slice("state")))
    0
  end

  def merge(state, number, options)
    found = pull(state, number)
    refusal = merge_refusal(found, options)
    if refusal
      found["state"] = "MERGED" if found["mergedElsewhere"]
      warn(refusal)
      return 1
    end

    found["state"] = "MERGED"
    state["merges"] << { "number" => found["number"], "subject" => options["--subject"],
                         "body" => options["--body"], "squash" => options["--squash"] }
    0
  end

  def rerun(state, id)
    run = state["runs"].fetch(id)
    if run["status"] != "completed" || run["rerunRefused"]
      run["status"] = "queued" if run["startedElsewhere"]
      warn("run #{id} cannot be rerun")
      return 1
    end

    run["status"] = "queued"
    run["conclusion"] = ""
    run["attempt"] += 1
    state["reruns"] << id
    0
  end

  def merge_refusal(found, options)
    return ALREADY_MERGED if found["state"] == "MERGED" || found["mergedElsewhere"]
    return "Pull request is not mergeable: the merge commit cannot be cleanly created." if found["conflicting"]

    "head commit mismatch" if found["headRefOid"] != options["--match-head-commit"]
  end

  def pull(state, number)
    state["pulls"].find { |candidate| candidate["number"].to_s == number }
  end
end

exit(FakeGh.new(ARGV.shift).call(ARGV))
