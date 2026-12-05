# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20690,07fc5bc0117c754782df3bf52bb89802b9e55d75,07fc5bc0"
    sha256 "6f1b23ed52e687f3cd449d1ea71b2c833d2dfe85f0545265646840ceef53d77f"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20690,07fc5bc0117c754782df3bf52bb89802b9e55d75,07fc5bc0"
    sha256 "b410cb7aa973dccb8e126dd39c0130a2e56103772bc1fe95b3d6abfe7f236c7e"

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
