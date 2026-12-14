# frozen_string_literal: true

cask "azahar" do
  version "2127.1.1"
  sha256 "a23434a62f920db9616c3b88c1ab61d00a1dfd12743491215fc2152b93310aa0"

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
