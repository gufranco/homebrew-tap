# frozen_string_literal: true

class Zsnes < Formula
  desc "Super Nintendo emulator, ported from x86 assembly to C"
  homepage "https://github.com/xyproto/zsnes"
  url "https://github.com/xyproto/zsnes/archive/refs/tags/v2.3.12.tar.gz"
  sha256 "08a90a7a22d5c6f274e50f1626a22a6988ed3c1afbe3d8b420a636ae2cfbd5d1"
  license "GPL-2.0-only"
  head "https://github.com/xyproto/zsnes.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "python@3.15" => :build
  depends_on "libpng"
  depends_on "sdl3"

  uses_from_macos "zlib"

  def install
    system "make", "PREFIX=#{prefix}"
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    ENV["ZSNES_SELFTEST"] = "1"
    ENV["SDL_VIDEODRIVER"] = "dummy"
    ENV["SDL_AUDIODRIVER"] = "dummy"
    assert_match "SELFTEST: PASS", shell_output("#{bin}/zsnes -v 0")
  end
end
