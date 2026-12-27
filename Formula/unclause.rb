class Unclause < Formula
  desc "Offline contract, Terms-of-Service, and itemized medical/vendor invoice auditor"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unclause"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-darwin-arm64.tar.gz"
      sha256 "d1ed938ee48acad8aedaea1444ced7d2b050eeefc507658f9b98b34ae93088d7"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-darwin-amd64.tar.gz"
      sha256 "8c0be65c9c21ffcecc386c9e04ad734816910b67cd3e3e98987ea4a5188ebee3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-linux-arm64.tar.gz"
      sha256 "111833e4ba95362abb6bd58b0ef61e07be7eb2d75b051efe9d276fee4e84e5f5"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-linux-amd64.tar.gz"
      sha256 "b671677a414a39a76acce1d528b05d4995247e8bc202db997bb45c86b3f59a91"
    end
  end

  def install
    bin.install "unclause"
  end

  test do
    assert_match "18/18", shell_output("#{bin}/unclause selftest")
  end
end
