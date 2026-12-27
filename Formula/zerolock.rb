class Zerolock < Formula
  desc "Offline SQL migration lock simulator and expand-contract rewriter in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/zerolock"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-arm64.tar.gz"
      sha256 "d0eed843940dd7254b209a5050b24efa9ace93c0d496df4cc1f449b134b65818"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-amd64.tar.gz"
      sha256 "78b776c342df0a5de3b9a990fc671c3058dda093816acf6acd4f963fdaeb42d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-arm64.tar.gz"
      sha256 "f10e64dec65af76dbba5b4dbbce0f0b8fb5477af2e1655b111cf535807ecb436"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-amd64.tar.gz"
      sha256 "4bd4f303c55b741fd4ba83bb93ef38e1ba5e01b84b609be242393dc61ae11b1f"
    end
  end

  def install
    bin.install "zerolock"
  end

  test do
    assert_match "22/22", shell_output("#{bin}/zerolock selftest")
  end
end
