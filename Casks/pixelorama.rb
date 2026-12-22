# frozen_string_literal: true

cask "pixelorama" do
  version "1.2.5"
  sha256 "6273d571f03d9c05c0e8dc752ca8cd7cae24d2ab15ee6120d30e7670ca857b4c"

  url "https://github.com/Orama-Interactive/Pixelorama/releases/download/v#{version}/Pixelorama-Mac.dmg"
  name "Pixelorama"
  desc "Free and open-source sprite editor and pixel art tool"
  homepage "https://orama-interactive.itch.io/pixelorama"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Pixelorama.app"

  zap trash: [
    "~/Library/Application Support/Pixelorama",
    "~/Library/Saved Application State/com.orama-interactive.Pixelorama.savedState",
  ]
end
