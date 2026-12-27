class Counterex < Formula
  desc "Finite-state model checker and CDCL bitvector overflow prover in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/counterex"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-arm64.tar.gz"
      sha256 "27a3e86cf41b77637e58ad50b6edf687a68a85b3460cae4d7f20da71297228b5"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-amd64.tar.gz"
      sha256 "32b8fa09ad69fcc1ab7b6fa41a07cd3610354ce42cfe4302dcd4f08d95fa2056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-arm64.tar.gz"
      sha256 "6672b71922c52df8d53535223272bddd345eeaa18010cbaf19082ce1751b7374"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-amd64.tar.gz"
      sha256 "2a7e69db1ec8a42d57c1c342f1b81658951abe25b10b7e7ea10c4efcec4dfa3f"
    end
  end

  def install
    bin.install "counterex"
  end

  test do
    assert_match "24/24", shell_output("#{bin}/counterex selftest")
  end
end
