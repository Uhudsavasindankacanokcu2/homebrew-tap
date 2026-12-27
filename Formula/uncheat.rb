class Uncheat < Formula
  desc "Anti-reward-hacking diff auditor, Red-to-Green prover, and mutation gate in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/uncheat"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/uncheat/releases/download/v#{version}/uncheat-darwin-arm64.tar.gz"
      sha256 "175efb7f7a04725980c32f0e082a57a44543c641325118f3182aa55a9643f2c1"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/uncheat/releases/download/v#{version}/uncheat-darwin-amd64.tar.gz"
      sha256 "682ea48703ed24971639083ba422a8260245fdb3e32c50d73dc79f5ed17a6214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/uncheat/releases/download/v#{version}/uncheat-linux-arm64.tar.gz"
      sha256 "57396f2bafcde2e85b0f92041820fe7f119ab757b29dd591cb79dc970f4d42bf"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/uncheat/releases/download/v#{version}/uncheat-linux-amd64.tar.gz"
      sha256 "75c79e17bbc656da6a0de4a811e88be05d670f0de5b1c4f0733b8cdd81c5ece5"
    end
  end

  def install
    bin.install "uncheat"
  end

  test do
    assert_match "26/26", shell_output("#{bin}/uncheat selftest")
  end
end
