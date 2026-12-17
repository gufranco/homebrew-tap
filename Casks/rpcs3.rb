# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20772,5a56107830e2331ec1907661adea9be0ec016ac5,5a561078"
    sha256 "636e915525f83353f014f944bf424ba7c2271cc9d6a0afd6cf1ea48b78e483a7"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20772,5a56107830e2331ec1907661adea9be0ec016ac5,5a561078"
    sha256 "bca4588879d8baf0e49efbd014b88dae773b5b96ecc7bab12ce1309105c13c37"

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
