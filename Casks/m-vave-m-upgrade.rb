# frozen_string_literal: true

cask "m-vave-m-upgrade" do
  version "2026.12.31.071200"
  sha256 "dd092327025cfbdffdc11b7990197a7aba9d9075d63e8f9699eb006cc3ba7b32"

  url "https://yms-file-store.oss-cn-hongkong.aliyuncs.com/software/pc/M-UPGRADE.dmg?v=#{version}"
  name "M-UPGRADE"
  desc "Firmware updater for M-VAVE effects pedals and SMK-37 keyboards"
  homepage "https://www.m-vave.com/download.html"

  livecheck do
    url :url
    strategy :header_match do |headers|
      Time.httpdate(headers["last-modified"]).utc.strftime("%Y.%m.%d.%H%M%S")
    end
  end

  depends_on macos: :monterey

  app "M-UPGRADE.app"
end
