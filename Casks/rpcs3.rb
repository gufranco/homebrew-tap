# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20691,ee50b804ac62483b452daa1e6df80ffed1e72c99,ee50b804"
    sha256 "7b71a24f8b314692cf19a068ab4c2db1e848584d8f3ba66e9eeb82a818b5bc94"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20691,ee50b804ac62483b452daa1e6df80ffed1e72c99,ee50b804"
    sha256 "f188f498eeed22b908507563fbfa31bc05b03db87ebeb1c5b6d0e2e1c34363e0"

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
