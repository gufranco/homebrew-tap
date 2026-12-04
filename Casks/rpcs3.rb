# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20685,63128b42f1cf3d6b2ac2e5a7b2a12abf029a32e4,63128b42"
    sha256 "cf1cc1b3586dd85ff7b57baabebaea12200bb2647cde1541489933890e056fe9"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20685,63128b42f1cf3d6b2ac2e5a7b2a12abf029a32e4,63128b42"
    sha256 "96bd8414f0ac1293c6f82995dd7fd683be2308bf993c9b3b5ac2dca2133ac78a"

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
