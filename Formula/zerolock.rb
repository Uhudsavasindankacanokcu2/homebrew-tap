class Zerolock < Formula
  desc "Offline SQL migration lock simulator and expand-contract rewriter in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/zerolock"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-arm64.tar.gz"
      sha256 "73f559f06773a6a1eb817727a9c8d8a808be12050c07066c01019ccb7fd79bb8"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-amd64.tar.gz"
      sha256 "79907d7b9afd5dcd052fe98bcf048f84a8236095768904810ff337729411fefe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-arm64.tar.gz"
      sha256 "36886ebb211f8e831093eae47444541df9b386ec9dd25a890bb35c835439264e"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-amd64.tar.gz"
      sha256 "de5fa3128947ff37eef9c57399d5b59e4ac71c93d301ba1bbd476cd6a32bf5f6"
    end
  end

  def install
    bin.install "zerolock"
  end

  test do
    assert_match "26/26", shell_output("#{bin}/zerolock selftest")
  end
end
