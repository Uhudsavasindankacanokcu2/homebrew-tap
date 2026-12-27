class Faultline < Formula
  desc "Drain-tree log template miner, pass-vs-fail structural log differ, OTLP/HAR waterfall analyzer, and first-domino crash localizer in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/faultline"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-darwin-arm64.tar.gz"
      sha256 "2a99c7fc7d07a74fcefa007665dde33b9971b83a82fe91045567b945a693e1a2"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-darwin-amd64.tar.gz"
      sha256 "9f096e2167262ddaf9d92f25a9117242011bb55f04184f431d934f52a3c93406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-linux-arm64.tar.gz"
      sha256 "dd5dcd3dbde549d50bf3251554d835af8676624b4d297030e9d03a26cf791194"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-linux-amd64.tar.gz"
      sha256 "4f27a30caa848e043c95659ef265716c28ed54372d45126ddb92c583d8e5aef1"
    end
  end

  def install
    bin.install "faultline"
  end

  test do
    assert_match "22/22", shell_output("#{bin}/faultline selftest")
  end
end
