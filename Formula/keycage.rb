class Keycage < Formula
  desc "Zero-secret local runtime, TLS 1.3 credential firewall, AWS SigV4 re-signer, and OS sandbox"
  homepage "https://github.com/Uhudsavasindankacanokcu2/keycage"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/keycage/releases/download/v#{version}/keycage_#{version}_darwin_arm64.tar.gz"
      sha256 "1e29d4997eceeecdcbf96c443c96d61dcd8ee017b7671702fae01652dca7b0d0"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/keycage/releases/download/v#{version}/keycage_#{version}_darwin_amd64.tar.gz"
      sha256 "297df49e0a3c8dca2ce45dd4694bbe593855d5f4709140c79f432cfa199169a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/keycage/releases/download/v#{version}/keycage_#{version}_linux_arm64.tar.gz"
      sha256 "a8bbd48a68db1952a337731bd3140f38230af701b7e3e829fdc3ffab3bb2974e"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/keycage/releases/download/v#{version}/keycage_#{version}_linux_amd64.tar.gz"
      sha256 "65bc4758c3a60fae523e974700f28fae2dd57865a68c045b842070b1d7fec570"
    end
  end

  def install
    bin.install "keycage"
  end

  test do
    assert_match "5/5 scenarios verified", shell_output("#{bin}/keycage demo")
  end
end
