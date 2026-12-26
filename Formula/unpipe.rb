class Unpipe < Formula
  desc "Zero-dependency GitHub Actions supply-chain auditor and commit-SHA pinner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unpipe"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_darwin_arm64.tar.gz"
      sha256 "ace0e4188bb8b5fcba8a1e55fb4bfb5c0fb0c6728d61917934370add673b6445"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_darwin_amd64.tar.gz"
      sha256 "76409827de2baa50943625ef991b2a2d060c9074b4bf9ebac69e914893afdfa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_linux_arm64.tar.gz"
      sha256 "d6113d82f7020ac4a52de5176b3e4d2b1563da3ece0e946fd80dd00242f25c64"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_linux_amd64.tar.gz"
      sha256 "54eec5ca91af2ae2562c6e4b67f3e6994c2f41a5c9fe9e776e1911ceeecad6fb"
    end
  end

  def install
    bin.install "unpipe"
  end

  test do
    assert_match "pinner", shell_output("#{bin}/unpipe test")
  end
end
