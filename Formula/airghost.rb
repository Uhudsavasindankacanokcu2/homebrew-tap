class Airghost < Formula
  desc "Zero-root LAN, smart-home, and hidden camera privacy scanner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/airghost"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_arm64.tar.gz"
      sha256 "2c5598a8bb89903dd0beb69d27d695c1ea7f1a0f1719a1025bc0f4970ec60db2"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_amd64.tar.gz"
      sha256 "b3d4cadc509760c86e08b33e78a7e39a5a5b99de3d0de5cff2226f7461a1728f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_arm64.tar.gz"
      sha256 "ea811f7622c7d05e1c4cc7797a3c8d1eef0b56b109a464cf35c9401ba63d7ba3"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_amd64.tar.gz"
      sha256 "b302bcce9214b84cbc8e32f39735caf1113098ce82dc7f9792595b3a642d5a7a"
    end
  end

  def install
    bin.install "airghost"
  end

  test do
    assert_match "airbnb", shell_output("#{bin}/airghost test")
  end
end
