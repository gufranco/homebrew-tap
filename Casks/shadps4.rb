# frozen_string_literal: true

cask "shadps4" do
  version "0.22.0"
  sha256 "7d4eeb8182b3177ce888363edce0424beee1353a083efedde0074aea77ba199b"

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
