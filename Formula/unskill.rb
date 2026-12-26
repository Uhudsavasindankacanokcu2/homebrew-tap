class Unskill < Formula
  desc "Pre-install security scanner and lockfile verifier for AI agent skills, MCP configs, and IDE hooks"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unskill"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_arm64.tar.gz"
      sha256 "f8aa6ce5d7327a91f849688974b4b23631f8e277762f136faaf5fee52c67159a"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_darwin_amd64.tar.gz"
      sha256 "da4ffbbbe4983b5608c9d779d05eb8ec7df7cd443166dc59287491fd6c879a35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_arm64.tar.gz"
      sha256 "604b1f3b8e6302e7d5128ad00ef78f3a592b9ed28a50e1017b97edd92240c29c"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unskill/releases/download/v#{version}/unskill_#{version}_linux_amd64.tar.gz"
      sha256 "aa77ab10e2852dec4634cc62c4123e944c84730346bdcc85fb3e5a2f2c718b7d"
    end
  end

  def install
    bin.install "unskill"
  end

  test do
    assert_match "lockfile", shell_output("#{bin}/unskill test")
  end
end
