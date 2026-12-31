# frozen_string_literal: true

cask "huion-tablet" do
  version "15.7.44"
  sha256 "c7653ee03eeb9ec68eeadc0b16a52b26b15888f6720725bfd9518dfef261d405"

  url "https://driverdl.huion.com/driver/Mac/HuionTablet_MacDriver_#{version}.dmg"
  name "Huion Tablet"
  desc "Driver and settings for Huion pen tablets and pen displays"
  homepage "https://www.huion.com/download"

  livecheck do
    url "https://www.huion.com/api/driver/driver_temp/66"
    regex(/HuionTablet[._-]MacDriver[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "HuionTablet.app"

  uninstall quit: "com.huion.HuionTablet"

  zap trash: [
    "~/Library/Application Support/HuionTablet",
    "~/Library/Caches/com.huion.HuionTablet",
    "~/Library/HTTPStorages/com.huion.HuionTablet",
    "~/Library/Preferences/com.huion.HuionTablet.plist",
    "~/Library/Saved Application State/com.huion.HuionTablet.savedState",
  ]
end
