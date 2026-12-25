# frozen_string_literal: true

cask "m-vave-midi-suite" do
  version "2026.12.25.011234"
  sha256 "28e8db68b61650f761d40bb88e085f48b0041acd3ec59f23ada1cfa02b0fa427"

  url "https://yms-file-store.oss-cn-hongkong.aliyuncs.com/software/pc/MidiSuite_new.dmg?v=#{version}"
  name "Midi Suite"
  desc "Editor for M-VAVE SMK keyboards and SMC pad and mixer controllers"
  homepage "https://www.m-vave.com/download.html"

  livecheck do
    url :url
    strategy :header_match do |headers|
      Time.httpdate(headers["last-modified"]).utc.strftime("%Y.%m.%d.%H%M%S")
    end
  end

  depends_on macos: :monterey

  app "MidiSuite.app"

  zap trash: [
    "~/Library/Application Scripts/com.musicalinstruments.musicalInstruments",
    "~/Library/Containers/com.musicalinstruments.musicalInstruments",
  ]
end
