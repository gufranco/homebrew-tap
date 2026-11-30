# frozen_string_literal: true

cask "azahar" do
  version "2127.1"
  sha256 "2064319165b4f7c04ab092ad7c149a590398f3b61a7fc3e2043c1aa0092c1bcb"

  url "https://github.com/azahar-emu/azahar/releases/download/#{version}/azahar-macos-universal-#{version}.zip"
  name "Azahar"
  desc "Nintendo 3DS emulator"
  homepage "https://azahar-emu.org/"

  livecheck do
    url "https://github.com/azahar-emu/azahar"
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "azahar-macos-universal-#{version}/Azahar.app"
end
