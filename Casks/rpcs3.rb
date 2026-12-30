# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20798,468c065c06a31bc2e82b697b73368b2b606c7510,468c065c"
    sha256 "886cbbe291f6d3765059e7867cc9de1414e0f53256f69fb9616110bedb4f8234"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20798,468c065c06a31bc2e82b697b73368b2b606c7510,468c065c"
    sha256 "e6ca3c8d36eb04d1cc8dc2c837ec19299b86d2f48c2feb472eed6e4842a77aaa"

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
