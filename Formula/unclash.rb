class Unclash < Formula
  desc "Structural 3-way Git merge driver and multi-agent worktree coordinator in Go"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unclash"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_darwin_arm64.tar.gz"
      sha256 "3683a978e6b4227b08b9f7c6e52cd5078ec038bb0419c24205aebe77e703b8c2"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_darwin_amd64.tar.gz"
      sha256 "9b559e16bd7f22e05bf03c339b266aaf8c7bf9ca6ae7ba4a2d7289cce09f4079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_linux_arm64.tar.gz"
      sha256 "6aa0d50f085d40393fb4ea46e07e1c50f60feccbb36611efb0eeeee274619b92"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unclash/releases/download/v#{version}/unclash_#{version}_linux_amd64.tar.gz"
      sha256 "6b6226625d549ab68fe1259b337301b5f7676f30a0ed923ff548aaa524f95bcf"
    end
  end

  def install
    bin.install "unclash"
  end

  test do
    assert_match "28/28", shell_output("#{bin}/unclash selftest")
  end
end
