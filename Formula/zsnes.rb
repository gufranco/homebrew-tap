# frozen_string_literal: true

class Zsnes < Formula
  desc "Super Nintendo emulator, ported from x86 assembly to C"
  homepage "https://github.com/xyproto/zsnes"
  url "https://github.com/xyproto/zsnes/archive/refs/tags/v2.3.15.tar.gz"
  sha256 "bc7488cfd9fcf1cdf4f87e902c83b63b5874061c7323c1261c3a33517d6e62d6"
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
