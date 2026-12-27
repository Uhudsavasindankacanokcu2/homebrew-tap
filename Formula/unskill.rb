class Unskill < Formula
  desc "Pre-install security scanner and lockfile verifier for AI agent skills, MCP configs, and IDE hooks"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unskill"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_arm64.tar.gz"
      sha256 "e86546ef8511c88827315af9477b88cfb23ed9f0ae3c4d71964dcdd6811bb85b"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_amd64.tar.gz"
      sha256 "df9877229969928ef0c4480d86ae26c027acf1195fd21c88b1fa359a1a68795a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_arm64.tar.gz"
      sha256 "cd82f9f45e0c4062d122ce9349dad51ecdc5c392889a702cc96cd7f718534107"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_amd64.tar.gz"
      sha256 "f55ce23e0ad8a23f13af087f7ca1aab5c7e13b06522f2e79f302821607d8cc35"
    end
  end

  def install
    bin.install "unskill"
  end

  test do
    assert_match "lockfile", shell_output("#{bin}/unskill test")
  end
end
