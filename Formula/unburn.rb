class Unburn < Formula
  desc "Offline AI agent token FinOps ledger, O(N^2) turn-tax autopsy, prompt-cache bust detector, and MCP schema bloat profiler in Go"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unburn"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_darwin_arm64.tar.gz"
      sha256 "dbabe3c09ae2d3c4badcaf4bc2670401ff4d699400dbb7baba72901fb5ac3714"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_darwin_amd64.tar.gz"
      sha256 "9f989e052d9e27dbb85d2a1d2cd011e0df021b76bd30c9ea549be0b58aa29aed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_linux_arm64.tar.gz"
      sha256 "fd56b9ae2bc5982f1234fece28b054484f0b82813ccef987bb9c6b497c649a59"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_linux_amd64.tar.gz"
      sha256 "7c0251756c02a0dd2b6b51dd2ae4e34f5480f471955dc79c47cd06bea40056fb"
    end
  end

  def install
    bin.install "unburn"
  end

  test do
    assert_match "18/18", shell_output("#{bin}/unburn selftest")
  end
end
