# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20806,43cc2751487d3fe2c194e8ed94eb40f49ee8b5dc,43cc2751"
    sha256 "adf99345a74c5706f2337dd0a97e5141bbcb47e1e8da51c11e733d3ad46805b2"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20806,43cc2751487d3fe2c194e8ed94eb40f49ee8b5dc,43cc2751"
    sha256 "e8b5689cbe578206236d377b92504495b2453c51042bb94d6e78d5b84e8353ca"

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
