# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20775,253dc1f6cf3abf9269ea14320e115e5a4e3a852f,253dc1f6"
    sha256 "001a898161d3a1aae4691babf790f75c63cfb6a3851a7063a92bf1b84992cb9d"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20775,253dc1f6cf3abf9269ea14320e115e5a4e3a852f,253dc1f6"
    sha256 "728643aba9a4d52eb5a8f72eb3e053af405259642131d192929043b7bc66d21d"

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
