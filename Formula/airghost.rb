class Airghost < Formula
  desc "Zero-root LAN, smart-home, and hidden camera privacy scanner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/airghost"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_arm64.tar.gz"
      sha256 "cdb2f9783b2915987a9dc3101530e4acd08c5ebb91f93c05c0447f23795f4ace"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_amd64.tar.gz"
      sha256 "1d754dd2547a56adcfd8b1be4e281ad1cd5e67e84dbd745b98f0175371ffd0b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_arm64.tar.gz"
      sha256 "ae2350cbcd5b3795296f9603dd16d1e9dbda6ac153f758ae200fe07b722bbfac"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_amd64.tar.gz"
      sha256 "b3060fe02fd280de7a8dc3cc68e21ab443ae650ade877956351eb47c0b0e93de"
    end
  end

  def install
    bin.install "airghost"
  end

  test do
    assert_match "airbnb", shell_output("#{bin}/airghost test")
  end
end
