class Unlayer < Formula
  desc "Offline OCI/Docker layer X-Ray, deleted-secret hunter, and Dockerfile slimmer"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unlayer"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_darwin_arm64.tar.gz"
      sha256 "8d68e9e89ba407f08d46f42f71dddfa27b9c57a75dc2ffa3c474e6b6cb3bc9d8"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_darwin_amd64.tar.gz"
      sha256 "6cf0b1a632367bacf1473413c4f8eb8e2dd42ebc09b5b75f711e0ee48667aa57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_linux_arm64.tar.gz"
      sha256 "ffa94315c7888db24c6b829c90ac4767ab7dd12673f88d16185b51bbe06b53f5"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_linux_amd64.tar.gz"
      sha256 "f29b3c61e263d47d902a3ef244fe116288aaa20ed15318746d8c20338b4d5abe"
    end
  end

  def install
    bin.install "unlayer"
  end

  test do
    assert_match "22/22", shell_output("#{bin}/unlayer selftest")
  end
end
