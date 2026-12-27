class Counterex < Formula
  desc "Finite-state model checker and CDCL bitvector overflow prover in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/counterex"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-arm64.tar.gz"
      sha256 "3737888e638c6e860dcaf6bc5f6ef7f0a369ded839257da19945c5a8a0f16cd1"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-darwin-amd64.tar.gz"
      sha256 "4ad45edab0b4c9f645b45d79db61c9f9f86e42d3d84202590e122fbe5380f93c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-arm64.tar.gz"
      sha256 "5949712c725b45862e56b52a273e4564bff711bd9b055aebddeb7fb3f60354fc"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/counterex/releases/download/v#{version}/counterex-linux-amd64.tar.gz"
      sha256 "a6c0041e7b96726855a36b1ec622f693f7c3969154602ec0c0eee7484d521650"
    end
  end

  def install
    bin.install "counterex"
  end

  test do
    assert_match "28/28", shell_output("#{bin}/counterex selftest")
  end
end
