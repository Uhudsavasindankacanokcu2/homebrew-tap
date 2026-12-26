class Undrift < Formula
  desc "Zero-dependency Rust cross-artifact truth verifier for docs, AI agent skills, manifests, and agent completion claims"
  homepage "https://github.com/Uhudsavasindankacanokcu2/undrift"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_arm64.tar.gz"
      sha256 "ffc4bb0d62ef1d9726b031bd134ed83504ac482489258a88c81b8d64e6967ede"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_amd64.tar.gz"
      sha256 "25c90c151c6034fdee9723a3a5a111ef44c8bdc5120fbba61996b3d3d6377b7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_linux_amd64.tar.gz"
      sha256 "5bf3470e1e9f0bd5925ca2ecb08c2bcabdda3f90e7538c80118929c0b90e7620"
    end
  end

  def install
    bin.install "undrift"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/undrift test")
  end
end
