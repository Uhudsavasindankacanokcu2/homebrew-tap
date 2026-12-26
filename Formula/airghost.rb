class Airghost < Formula
  desc "Zero-root LAN, smart-home, and hidden camera privacy scanner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/airghost"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_arm64.tar.gz"
      sha256 "a62f40c15767a773f0eb7e234727d1d04aca002e9eff37651b0cc1ef1bdf7dac"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_amd64.tar.gz"
      sha256 "5bdb8f8d8a50e1125cae9d28c1b4b15c6631a74bcf4f424a5d99747226dcd9d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_arm64.tar.gz"
      sha256 "fc8029e3ec0d5a7c88b3d3e37b683daf3d129e1534514ace49b3e2436a7598bd"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_amd64.tar.gz"
      sha256 "029752d87370a06e42b8f4f8734e0edbbe4457027bd22aab457a7f62cbd83002"
    end
  end

  def install
    bin.install "airghost"
  end

  test do
    assert_match "airbnb", shell_output("#{bin}/airghost test")
  end
end
