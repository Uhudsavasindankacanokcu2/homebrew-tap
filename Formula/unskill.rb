class Unskill < Formula
  desc "Pre-install security scanner and lockfile verifier for AI agent skills, MCP configs, and IDE hooks"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unskill"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_arm64.tar.gz"
      sha256 "af05de391179c6215ebb147c31bd28ef15bed94dadcb36b6d4f62f80e3a03aa5"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_amd64.tar.gz"
      sha256 "e8470f4c42f941675b1780c168c9bbe49d85de39fad50de2b98ff12e3eb7b0ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_arm64.tar.gz"
      sha256 "109fb435e72fb026a543d151fc85b8e612ae7b283c5a1c23d8f833f6630f3887"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_amd64.tar.gz"
      sha256 "8149d105989c75db164a169fb70b50a17bcfb256a9ca0a6dc1aeeb17a5bc91a4"
    end
  end

  def install
    bin.install "unskill"
  end

  test do
    assert_match "lockfile", shell_output("#{bin}/unskill test")
  end
end
