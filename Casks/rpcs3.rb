# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20816,726ef09504caf7c6f39311bfaccc845e7862b69b,726ef095"
    sha256 "b6c65f3909768f375541371e701cf2222f1dec7ce7fb5cf94891548c0c1d28fc"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20816,726ef09504caf7c6f39311bfaccc845e7862b69b,726ef095"
    sha256 "4121e7de833db19f38d2dd6c91156668827d34e2d764302a84dfa711f58d502a"

    url "https://github.com/RPCS3/rpcs3-binaries-mac/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos.7z"
  end

  name "RPCS3"
  desc "PlayStation 3 emulator and debugger"
  homepage "https://rpcs3.net/"

  livecheck do
    url :url
    regex(/rpcs3[._-]v?(\d+(?:\.\d+)+-\d+)-\h+[._-]macos/i)
    strategy :github_latest do |json, regex|
      commit = json["tag_name"]&.delete_prefix("build-")
      next if commit.blank?

      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{commit},#{commit[0, 8]}"
      end
    end
  end

  depends_on macos: :sequoia

  app "RPCS3.app"
end
