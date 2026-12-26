class Undrift < Formula
  desc "Zero-dependency Rust cross-artifact truth verifier for docs, AI agent skills, manifests, and agent completion claims"
  homepage "https://github.com/Uhudsavasindankacanokcu2/undrift"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_arm64.tar.gz"
      sha256 "f1384153e7e9b4c8fe6ad04b8209e8a58434b07eb27b4e51c154cbd9bfefa094"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_amd64.tar.gz"
      sha256 "1521ce8e11930d3705f4f7b9db1e763c07c45ba4824e20212773765792f26851"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_linux_amd64.tar.gz"
      sha256 "abca069a771122eb8f9042710519d78b0e6ca6a84cab515a5cebab963bc511e6"
    end
  end

  def install
    bin.install "undrift"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/undrift test")
  end
end
