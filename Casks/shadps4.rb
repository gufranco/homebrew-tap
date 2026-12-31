# frozen_string_literal: true

cask "shadps4" do
  version "0.22.5"
  sha256 "cf28570ae7c22bf3eb5aedec66b515342f3bdef3b458a1240381b5d8d34ba10a"

  url "https://github.com/shadps4-emu/shadPS4/releases/download/v.#{version}/shadps4-macos-sdl-#{version}.zip"
  name "shadPS4"
  desc "PlayStation 4 emulator"
  homepage "https://shadps4.net/"

  livecheck do
    url "https://github.com/shadps4-emu/shadPS4"
    strategy :github_latest
  end

  depends_on macos: :tahoe

  binary "shadps4"

  caveats do
    requires_rosetta
  end
end
