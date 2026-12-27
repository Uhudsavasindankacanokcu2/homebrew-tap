class Pdfsurgeon < Formula
  desc "Inspect PDF revision history, strip hidden text/EXIF/JS, fill AcroForms, diff revisions, and scrub glyph streams"
  homepage "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_darwin_arm64.tar.gz"
      sha256 "e5f9737127c6fb8894b0b2a5ef0d49cc7e0c61cef0ccbe01ed32408441743b86"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_darwin_amd64.tar.gz"
      sha256 "e9fb45d04e1d616a0636d2f06c9d03fb52808208d1fa3dd4f7054c3dfafc6ae4"
    end
  end

  on_linux do
    url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_linux_amd64.tar.gz"
    sha256 "79a808aa222dc28ffdbf3611f125bee35378858d87c3dcf2459900f577e5fead"
  end

  def install
    bin.install "pdfsurgeon"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/pdfsurgeon test")
  end
end
