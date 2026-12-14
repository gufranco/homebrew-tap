# frozen_string_literal: true

cask "huion-tablet" do
  version "15.7.40"
  sha256 "06fb172fb3c83cd269d14083e9f62440294157a0cbb0e842ab506f31c9c525ac"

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
