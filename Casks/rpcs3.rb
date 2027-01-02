# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20821,b14e9594b1de845b1e6aa3f944da60d43c299305,b14e9594"
    sha256 "d2da130796ef2c72f58d31ef087041cde79a203895ffb10a8b664dd3446fb099"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20821,b14e9594b1de845b1e6aa3f944da60d43c299305,b14e9594"
    sha256 "ff2d66725dc24c408b9052c1db5b8441486eb2257b0d57c2bb8341cc3006935c"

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
