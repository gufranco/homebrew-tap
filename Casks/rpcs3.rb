# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20769,33afa21ffc9df88724b54fe610661dff569353ef,33afa21f"
    sha256 "ba02f54d0fc15cb55dbca906e358e6f213a8d4bcbca2a10ce42d2d796885188e"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20769,33afa21ffc9df88724b54fe610661dff569353ef,33afa21f"
    sha256 "2140e64ce8d8fb761e91df5778907fc260a7263c39994e5bcdebc52480462695"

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
