# frozen_string_literal: true

require "test_helper"

class RedumperTest < Minitest::Test
  FORMULA = File.expand_path("../../Formula/redumper.rb", __dir__).freeze
  UPSTREAM_COMPILER = "llvm@18"

  def test_builds_with_the_compiler_release_the_upstream_toolchain_names
    # Arrange
    text = File.read(FORMULA)

    # Act
    compilers = text.scan(/^  depends_on "(llvm[^"]*)" => :build$/).flatten

    # Assert
    assert_equal [UPSTREAM_COMPILER], compilers
  end

  def test_reports_the_upstream_build_number_the_url_names
    # Arrange
    text = File.read(FORMULA)

    # Act
    url = text[Regexp.new('^  url "([^"]+)"$'), 1]

    # Assert
    assert_match(%r{\Ahttps://github\.com/superg/redumper/archive/refs/tags/b\d+\.tar\.gz\z}, url)
    assert_includes text, "-DREDUMPER_VERSION_BUILD=b\#{version}\n"
  end

  def test_the_test_block_hashes_an_image_without_a_disc_drive
    # Arrange
    text = File.read(FORMULA)

    # Act
    test_block = text[/^  test do\n(.*?)^  end\n/m, 1]

    # Assert
    assert_includes test_block, "redumper hash --image-name=disc"
    assert_includes test_block, "e125b3b7525bd2a65d9bc7591f6cfedaf57a034a"
  end
end
