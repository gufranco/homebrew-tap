# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20820,cf7c9806a956d587f725139cfd479f3dea6ea229,cf7c9806"
    sha256 "6912a2537c3e2034e6053957701083ed63450ed3e6794f1aaa0ea11a4c30917a"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20820,cf7c9806a956d587f725139cfd479f3dea6ea229,cf7c9806"
    sha256 "f6e051959df55af822f456f63d2ee481f6de250d8d673225b8226f63ff6751b5"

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
