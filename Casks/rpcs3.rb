# frozen_string_literal: true

cask "rpcs3" do
  on_arm do
    version "0.0.44-20682,df28607d0bab0a298fc35bc07bbe7d40e01e7e38,df28607d"
    sha256 "82ae8dabfdf21abc7d7261eb57d620663d469dbd96bd91d7ec2c4a4874cad78b"

    url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.second}/rpcs3-v#{version.csv.first}-#{version.csv.third}_macos_aarch64.7z"
  end
  on_intel do
    version "0.0.44-20682,df28607d0bab0a298fc35bc07bbe7d40e01e7e38,df28607d"
    sha256 "9df5a2238b5513c4d2b9c1473afca7249eab6d8317f045d87b081cc7ee0f885e"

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
