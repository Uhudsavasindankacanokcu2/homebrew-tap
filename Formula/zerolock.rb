class Zerolock < Formula
  desc "Offline SQL migration lock simulator and expand-contract rewriter in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/zerolock"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-arm64.tar.gz"
      sha256 "3e11a7e7b83069fb1db724c2a3be0856ac352810394eb9575049a85b411009ff"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-darwin-amd64.tar.gz"
      sha256 "0781cb8663dee765090ef76bbe6b2fc26be0c8275456ac6958ff28c7e245e5f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-arm64.tar.gz"
      sha256 "96b0224734cb48f432ad4ac697c1917d542d94d4b7236455be1ace91c329815b"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/zerolock/releases/download/v#{version}/zerolock-linux-amd64.tar.gz"
      sha256 "9d1b4f21d2044dfa9524609e13a728f1abb0b2bd036aa695440abc0d73e2a5d1"
    end
  end

  def install
    bin.install "zerolock"
  end

  test do
    assert_match "26/26", shell_output("#{bin}/zerolock selftest")
  end
end
