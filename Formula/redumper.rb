# frozen_string_literal: true

class Redumper < Formula
  desc "Low-level dumper for CD, DVD, HD DVD and Blu-ray discs"
  homepage "https://github.com/superg/redumper"
  url "https://github.com/superg/redumper/archive/refs/tags/b793.tar.gz"
  sha256 "5747bb1408b0c8ad448f28bbbe1a7977cdab5ccd4208194234b59450c4448913"
  license "GPL-3.0-only"
  head "https://github.com/superg/redumper.git", branch: "main"

  livecheck do
    url :stable
    regex(/^b(\d+)$/i)
    throttle days: 7
  end

  depends_on "cmake" => :build
  depends_on "googletest" => :build
  depends_on "llvm@18" => :build
  depends_on "ninja" => :build
  depends_on :macos

  def install
    args = %W[
      -DCMAKE_CXX_COMPILER=#{Utils::Path.formula_opt_bin("llvm@18")}/clang++
      -DCMAKE_CXX_FLAGS=-Wno-elaborated-enum-base
      -DFETCHCONTENT_FULLY_DISCONNECTED=ON
      -DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS
      -DHOMEBREW_ALLOW_FETCHCONTENT=ON
      -DREDUMPER_VERSION_BUILD=b#{version}
    ]

    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", *args, *std_cmake_args
    system "cmake", "--build", "build", "--target", "redumper"
    bin.install "build/redumper"
  end

  test do
    assert_match "redumper (build: b#{version})", shell_output("#{bin}/redumper --version")

    (testpath/"disc.iso").binwrite("\0" * 204_800)
    assert_match 'sha1="e125b3b7525bd2a65d9bc7591f6cfedaf57a034a"',
                 shell_output("#{bin}/redumper hash --image-name=disc")
  end
end
