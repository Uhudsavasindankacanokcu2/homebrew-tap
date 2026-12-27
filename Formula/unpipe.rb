class Unpipe < Formula
  desc "Zero-dependency GitHub Actions, GitLab CI, and Azure Pipelines supply-chain auditor and commit-SHA pinner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unpipe"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_darwin_arm64.tar.gz"
      sha256 "13c2f9bcadee0f014fd85dfa36151a9d318bf7e4d4e7bc798f3f02f3dc8b2e45"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_darwin_amd64.tar.gz"
      sha256 "67aee1bffae61bbdc424f7c9509bcd3309095da4c70fb02124f66d1a0132675a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_linux_arm64.tar.gz"
      sha256 "b596ee9b0a22078122cd275bce89f7f682c130ef419bae300eb40983ab425ca3"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unpipe/releases/download/v#{version}/unpipe_#{version}_linux_amd64.tar.gz"
      sha256 "c55253a268909b017ba463c225f9bd4eee045487bbb792ce2f9e88c9f83e4d19"
    end
  end

  def install
    bin.install "unpipe"
  end

  test do
    assert_match "pinner", shell_output("#{bin}/unpipe test")
  end
end
