# frozen_string_literal: true

require "test_helper"

class FlycastTest < Minitest::Test
  CASK = File.expand_path("../../Casks/flycast.rb", __dir__).freeze

  def test_installs_the_universal_build_for_both_architectures
    # Arrange
    text = File.read(CASK)

    # Act
    url = text[Regexp.new('^  url "([^"]+)"'), 1]

    # Assert
    assert_equal "https://github.com/flyinghead/flycast/releases/download/v\#{version}/" \
                 "flycast-macOS-\#{version}.zip", url
    refute_includes text, "arch "
  end
end
