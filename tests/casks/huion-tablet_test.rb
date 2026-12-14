# frozen_string_literal: true

require "test_helper"

class HuionTabletTest < Minitest::Test
  CASK = File.expand_path("../../Casks/huion-tablet.rb", __dir__).freeze

  def test_downloads_the_numbered_driver_build_of_its_version
    # Arrange
    text = File.read(CASK)

    # Act
    url = text[Regexp.new('^  url "([^"]+)"'), 1]

    # Assert
    assert_equal "https://driverdl.huion.com/driver/Mac/HuionTablet_MacDriver_\#{version}.dmg", url
    assert_match(/^  version "\d+(?:\.\d+)+"$/, text)
    assert_match(/^  sha256 "\h{64}"$/, text)
  end

  def test_reads_new_versions_from_the_driver_list_of_the_h320m
    # Arrange
    text = File.read(CASK)

    # Act
    livecheck = text[/^  livecheck do\n(.*?)^  end$/m, 1]

    # Assert
    assert_includes livecheck, 'url "https://www.huion.com/api/driver/driver_temp/66"'
    assert_includes livecheck, "HuionTablet[._-]MacDriver[._-]v?"
  end
end
