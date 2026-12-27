class Lifesql < Formula
  desc "Import mbox, chat exports, Apple Health, bank CSV/OFX, and browser history into a standalone SQLite3 file"
  homepage "https://github.com/Uhudsavasindankacanokcu2/lifesql"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-darwin-arm64.tar.gz"
      sha256 "cfa00197666e0cebc7b7befe67cf3592b44615235997130f311143f112c24177"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-darwin-amd64.tar.gz"
      sha256 "40b8eec0511344c1e9933060ca4fe0fe89a6f787d84d50ae5cc83b904e0bd93a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-linux-arm64.tar.gz"
      sha256 "0b3cfe3057857139575b4406b7aca7e9f5d0bf5468b705909479c05c2f0b70d6"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-linux-amd64.tar.gz"
      sha256 "bf20b46867614260353fe535dc7f860fa13291942c68528307fce939218aa53e"
    end
  end

  def install
    bin.install "lifesql"
  end

  test do
    assert_match "18/18", shell_output("#{bin}/lifesql selftest")
  end
end
