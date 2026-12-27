class Briefmap < Formula
  desc "Zero-dependency polyglot call-graph context slicer, stack-trace localizer, blast-radius analyzer, and MCP server"
  homepage "https://github.com/Uhudsavasindankacanokcu2/briefmap"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_arm64.tar.gz"
      sha256 "d23115b92dcd694a92af54d7881bb232f9b353fa8d58aa57079d5f758ac8f43e"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_amd64.tar.gz"
      sha256 "768fa85932bd92a81c9c06805c00a0a28a1db0315733ef5909ed6c497be37192"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_arm64.tar.gz"
      sha256 "4d655d8e2809cb57abba8763a2bd9289d78f606e13f2b5e6701dd0b8a21f5374"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_amd64.tar.gz"
      sha256 "b68629e87aae214856fe58bfd476004714b400f05c6262a83c16bb1403795e26"
    end
  end

  def install
    bin.install "briefmap"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/briefmap test")
  end
end
