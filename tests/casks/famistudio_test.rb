# frozen_string_literal: true

require "test_helper"

class FamistudioTest < Minitest::Test
  CASK = File.expand_path("../../Casks/famistudio.rb", __dir__).freeze

  def test_installs_the_universal_build_for_both_architectures
    # Arrange
    text = File.read(CASK)

    # Act
    url = text[Regexp.new('^  url "([^"]+)"'), 1]

    # Assert
    assert_equal "https://github.com/BleuBleu/FamiStudio/releases/download/\#{version}/" \
                 "FamiStudio\#{version.no_dots}-MacOS.zip", url
    refute_includes text, "arch "
  end

  def test_brings_the_dotnet_release_the_launcher_looks_for
    # Arrange
    text = File.read(CASK)

    # Act
    dependency = text[Regexp.new('depends_on formula: "([^"]+)"'), 1]

    # Assert
    assert_equal "dotnet@8", dependency
  end
end
