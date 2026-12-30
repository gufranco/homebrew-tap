# frozen_string_literal: true

cask "famistudio" do
  version "4.5.5"
  sha256 "c80512f1d9e818ea5314bcbf07c120364198a84d3c34940190bd9b2234c12d66"

  url "https://github.com/BleuBleu/FamiStudio/releases/download/#{version}/FamiStudio#{version.no_dots}-MacOS.zip"
  name "FamiStudio"
  desc "Music editor for the NES and Famicom"
  homepage "https://famistudio.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "dotnet@8"
  depends_on :macos

  app "FamiStudio.app"
end
