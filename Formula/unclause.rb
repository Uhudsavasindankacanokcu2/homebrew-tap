class Unclause < Formula
  desc "Offline contract, Terms-of-Service, and itemized medical/vendor invoice auditor"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unclause"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-darwin-arm64.tar.gz"
      sha256 "766f6c907a8370dff6076069107ae3bf4336d343f296990b4200bb63da86b8ff"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-darwin-amd64.tar.gz"
      sha256 "d2f79bb509d004eed29c87a9f61d80797e22da279874381a62c9cd11c3221d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-linux-arm64.tar.gz"
      sha256 "10cb3616acdefbffe6613048f9ec64d208e33ce21d50bfbfe57a4f8be1094a04"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclause/releases/download/v#{version}/unclause-linux-amd64.tar.gz"
      sha256 "99d5b35ebd1948d5a95f4d5bee14b806d92ae1ba6fe2554fba439374462d8ce9"
    end
  end

  def install
    bin.install "unclause"
  end

  test do
    assert_match "22/22", shell_output("#{bin}/unclause selftest")
  end
end
