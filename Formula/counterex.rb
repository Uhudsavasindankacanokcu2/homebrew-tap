class Counterex < Formula
  desc "Finite-state model checker and CDCL bitvector overflow prover in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/counterex"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-arm64.tar.gz"
      sha256 "3e29dcf499f42a9c36d245f312e2d7eff47abdf7bb87c43222c514afc01e5345"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-amd64.tar.gz"
      sha256 "a468d8ba3bc691526191a6ec92955ebd177a4b6dfd9da9296bbd0cba4bb6d9f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-arm64.tar.gz"
      sha256 "cabe5e3e275e83e6eb3d4ef02b6caebfb3a448c417f75164c2e3cac0125d4420"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-amd64.tar.gz"
      sha256 "75ec7f5f085b6fd2e08d25635ee2bc6fc22130b0fb6397931a133ca7ab2126af"
    end
  end

  def install
    bin.install "counterex"
  end

  test do
    assert_match "28/28", shell_output("#{bin}/counterex selftest")
  end
end
