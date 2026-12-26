class Briefmap < Formula
  desc "Zero-dependency polyglot call-graph context slicer, stack-trace localizer, blast-radius analyzer, and MCP server"
  homepage "https://github.com/Uhudsavasindankacanokcu2/briefmap"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_arm64.tar.gz"
      sha256 "d99adde9c6075b1a02926844532913dae3fa04cf5bf53f4854e763049bc65274"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_darwin_amd64.tar.gz"
      sha256 "e8d3761bf2e2fa7d586abff569a6d9495bfa851a1a6731d5532aa6514a0cfc38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_arm64.tar.gz"
      sha256 "97265dbd537a0b8710efce92e288a32b7ca376a885b09d00a0dde3c9560d8f65"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/briefmap/releases/download/v#{version}/briefmap_#{version}_linux_amd64.tar.gz"
      sha256 "7de9be525f60c871d289f6a43e90ab25becfa4935f8c192d7b6b80f58aad2750"
    end
  end

  def install
    bin.install "briefmap"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/briefmap test")
  end
end
