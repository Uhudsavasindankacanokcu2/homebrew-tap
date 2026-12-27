class Unlayer < Formula
  desc "Offline OCI/Docker layer X-Ray, deleted-secret hunter, and Dockerfile slimmer"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unlayer"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_darwin_arm64.tar.gz"
      sha256 "6d9f13ad93f284e68c8fbca18463a0a77a0a633d771380e4849f64a31e761338"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_darwin_amd64.tar.gz"
      sha256 "ab0bee15cbb666b218c4ea7fba3bf370ccc3a9303fda515a1d42b56d9856dbe2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_linux_arm64.tar.gz"
      sha256 "7b236110957a3f3a38c27631cb1e1f28a7aaee9325850a3da7bb1b49b1ce0472"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unlayer/releases/download/v#{version}/unlayer_#{version}_linux_amd64.tar.gz"
      sha256 "a5233c2289224e0c696406fd4892ae877356dc31ebbebfc81b7c1cc3598793bc"
    end
  end

  def install
    bin.install "unlayer"
  end

  test do
    assert_match "26/26", shell_output("#{bin}/unlayer selftest")
  end
end
