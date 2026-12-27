class Undrift < Formula
  desc "Zero-dependency Rust cross-artifact truth verifier for docs, AI agent skills, manifests, and agent completion claims"
  homepage "https://github.com/Uhudsavasindankacanokcu2/undrift"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_arm64.tar.gz"
      sha256 "bfd7f9270780efdea96683ab3d3d340492714a8ed8316ba679f418c9f2ab8510"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_darwin_amd64.tar.gz"
      sha256 "98c79b284fd9c01cffd15a0d2f0e85844494787b04f49aaa450f00f396d3542b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/undrift/releases/download/v#{version}/undrift_#{version}_linux_amd64.tar.gz"
      sha256 "dc73f936a84ce36febdf4709d14dca3a9435e7775a3764300a874eb0b941d6c3"
    end
  end

  def install
    bin.install "undrift"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/undrift test")
  end
end
