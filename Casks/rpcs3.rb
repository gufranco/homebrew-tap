# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.43-20673,4421bdee3e4584e51d389183eb236b8090a1bcdf,4421bdee"
    sha256 "dde1521949c44e2c60103b69522d2f590debb4cd105668a0225794c4b32d9741"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.43-20673,4421bdee3e4584e51d389183eb236b8090a1bcdf,4421bdee"
    sha256 "a06a8e747c9628f74c3031b30c37db852255b303b09cdd495a7b48b9f54221c7"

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
