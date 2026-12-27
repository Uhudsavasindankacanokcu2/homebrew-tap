class Unclash < Formula
  desc "Structural 3-way Git merge driver and multi-agent worktree coordinator in Go"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unclash"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_darwin_arm64.tar.gz"
      sha256 "250b8edd0720e0d95a405a1b6b63d666b42ad63524395b768de3447aab427b76"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_darwin_amd64.tar.gz"
      sha256 "462a219bf994297756a1b3df1b02481fcc8e13d790f149b63d998e0f409d381b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_linux_arm64.tar.gz"
      sha256 "16e482e12593a62f4f6cc6100452b1fb74463274653b41cd7a40cae78aa57867"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_linux_amd64.tar.gz"
      sha256 "786d1518e32f712fdec90e3f9eca25b8ae7e79dcbfbdbd0a77d9700316b5e958"
    end
  end

  def install
    bin.install "unclash"
  end

  test do
    assert_match "24/24", shell_output("#{bin}/unclash selftest")
  end
end
