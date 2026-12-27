class Unburn < Formula
  desc "Offline AI agent token FinOps ledger, O(N^2) turn-tax autopsy, prompt-cache bust detector, and MCP schema bloat profiler in Go"
  homepage "https://github.com/Uhudsavasindankacanokcu2/unburn"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_darwin_arm64.tar.gz"
      sha256 "6e91e3e2f01ef784aada48a823f645e77e1d250e08859b41436675ef4b014d4a"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_darwin_amd64.tar.gz"
      sha256 "165f40f003b6fad48681e5039e519d5bee7a4ac3eb8dac02ce103a8169a8776f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_linux_arm64.tar.gz"
      sha256 "a2d66574a8ee31bc48589ef45d8e9a3974db7c27948008cd929ee1a561893ba9"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/unburn/releases/download/v#{version}/unburn_#{version}_linux_amd64.tar.gz"
      sha256 "0a896323d185e6c2879e0f477dc35cd4419ea99c16f214b0b970f888183cc080"
    end
  end

  def install
    bin.install "unburn"
  end

  test do
    assert_match "22/22", shell_output("#{bin}/unburn selftest")
  end
end
