# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20684,67d376314e61f6505b59cbe63734dacbac8528b4,67d37631"
    sha256 "484d254c573cfb9fe13c99483087b43dda7117efc8b1008bc999016608550a60"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20684,67d376314e61f6505b59cbe63734dacbac8528b4,67d37631"
    sha256 "d60f6e34ba7e6f9ae2c1b1e23a8580164c8eb107918dfce9dc8b6f0e21112097"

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
