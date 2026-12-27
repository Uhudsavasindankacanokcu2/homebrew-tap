class Faultline < Formula
  desc "Drain-tree log template miner, pass-vs-fail structural log differ, OTLP/HAR waterfall analyzer, and first-domino crash localizer in Rust"
  homepage "https://github.com/Uhudsavasindankacanokcu2/faultline"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-darwin-arm64.tar.gz"
      sha256 "a42e8ecc43ef977f7265f26055360910eb5c321346ce7ba46b136782f9a2a1e8"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-darwin-amd64.tar.gz"
      sha256 "bd5f3d26ea3c38666896abe61d8f5ab46e1372dd95ef5b0a0529e8ae3d6ec8a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-linux-arm64.tar.gz"
      sha256 "83792a02da3badf407e05de467e6b3f6317df165503bcf67eeefe8d0f1216126"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/faultline/releases/download/v#{version}/faultline-linux-amd64.tar.gz"
      sha256 "642397e3b0cabe0b64bbc8a8e5e57bf7571ee3e81855a05284ee20bf9f624256"
    end
  end

  def install
    bin.install "faultline"
  end

  test do
    assert_match "18/18", shell_output("#{bin}/faultline selftest")
  end
end
