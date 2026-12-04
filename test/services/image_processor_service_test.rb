require "test_helper"

class ImageProcessorServiceTest < ActiveSupport::TestCase
  include ActionDispatch::TestProcess::FixtureFile

  test "stores uploads as real WebP" do
    upload = fixture_file_upload("photo.png", "image/png")

    blob = ImageProcessorService.process(upload)
    data = blob.download

    assert_equal "photo.webp", blob.filename.to_s
    assert_equal "image/webp", blob.content_type
    assert_equal "RIFF", data[0, 4]
    assert_equal "WEBP", data[8, 4]
  end
end
