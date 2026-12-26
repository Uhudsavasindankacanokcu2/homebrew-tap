class Airghost < Formula
  desc "Zero-root LAN, smart-home, and hidden camera privacy scanner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/airghost"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_arm64.tar.gz"
      sha256 "3b86db3c04eba317d81d1f969c66c6967842edd14316726f109148e48344125e"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_amd64.tar.gz"
      sha256 "cf86553ea2c23bd556bf07960856d761622e9ac373e03b2958feeefede961f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_arm64.tar.gz"
      sha256 "9166d569bfe3192c457dc03a9e9a3c7574aa7e60ba26030c349c1fc00e1f09d5"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_amd64.tar.gz"
      sha256 "fa6403be9857f4f70a3bd5d01d6837e11a96e3bffb0fb0c6b7f1c0e032b29de6"
    end
  end

  def install
    bin.install "airghost"
  end

  test do
    assert_match "airbnb", shell_output("#{bin}/airghost test")
  end
end
