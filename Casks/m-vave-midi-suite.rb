# frozen_string_literal: true

cask "m-vave-midi-suite" do
  version "2026.12.11.072625"
  sha256 "a2ed4aa91c7815f6f4a7e26b42a885bbf86d0c1e69d01459c567c76df6ceb536"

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
