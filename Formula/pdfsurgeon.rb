class Pdfsurgeon < Formula
  desc "Inspect PDF revision history, strip hidden text/EXIF/JS, fill AcroForms, diff revisions, and scrub glyph streams"
  homepage "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_darwin_arm64.tar.gz"
      sha256 "56865695db04d653a9fa4b55934e747aaf1583f87643190851de73d4244942df"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_darwin_amd64.tar.gz"
      sha256 "6db83259445a4e3a31e1dddb889d7c173971ab8640be4575f02c8a56459389c9"
    end
  end

  on_linux do
    url "https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon/releases/download/v#{version}/pdfsurgeon_#{version}_linux_amd64.tar.gz"
    sha256 "e0221ceda5e2aa4d732775668c706b739e19840db3b5aabd3d863508dde5187a"
  end

  def install
    bin.install "pdfsurgeon"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/pdfsurgeon test")
  end
end
