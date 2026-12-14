# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20697,b42e424bfda29b12c35a9f7f704d5a4edb304e01,b42e424b"
    sha256 "850227154a35e1b91a8a5422f489a9c8fe733999225ce8e8b61850a1806c9b83"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20697,b42e424bfda29b12c35a9f7f704d5a4edb304e01,b42e424b"
    sha256 "cf4b1377ed2975a19755c7e179a7c714bf8c4a4db7f3e8d22a8546c875d1100a"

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
