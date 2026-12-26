class Briefmap < Formula
  desc "Zero-dependency polyglot call-graph context slicer, stack-trace localizer, blast-radius analyzer, and MCP server"
  homepage "https://github.com/Uhudsavasindankacanokcu2/briefmap"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_arm64.tar.gz"
      sha256 "1162186e7ff97d981b2c876ebfbafc5628fd284ffe322558c711b1f1c6f184c9"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_amd64.tar.gz"
      sha256 "3a8f062be77ee8dbff5713651b6a7c99a1da09da792e4381f85e4cf713d5b2fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_arm64.tar.gz"
      sha256 "44cef66f5f3cf02993d76ff9e5f96d61075f38fd58cc33b0b21d4616a0ded8c7"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_amd64.tar.gz"
      sha256 "5bc540840aed8e14c4aaf09dd18f9a87da2ef2308463eb7df850e7175340ba50"
    end
  end

  def install
    bin.install "briefmap"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/briefmap test")
  end
end
