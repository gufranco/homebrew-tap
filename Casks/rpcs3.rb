# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.43-20669,3707d20f22124ab1b43098b1561754fb84436561,3707d20f"
    sha256 "e754b521ec8b96cf83f771deb45c4502e661c8a7a2780342bd664ea2a317cb3e"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.43-20669,3707d20f22124ab1b43098b1561754fb84436561,3707d20f"
    sha256 "8170b54677d225c7ac1c1a39a82475f75d13813fc38cc1e0924fc1a3b0ad9b0d"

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
