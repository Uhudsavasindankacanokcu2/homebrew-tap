class Stepback < Formula
  desc "APFS clonefile and Linux FICLONE workspace + SQLite snapshots, automatic command rollback, and CoW sandboxes"
  homepage "https://github.com/Uhudsavasindankacanokcu2/stepback"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/stepback/releases/download/v#{version}/stepback-darwin-arm64.tar.gz"
      sha256 "99483b04b7b7ea9ae8d8a6a735585d5505a7cd9ae85e1b2433ba76b4a1403db4"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/stepback/releases/download/v#{version}/stepback-darwin-amd64.tar.gz"
      sha256 "c6201e835ed98ffb7c029c0e0e10324d8b73fe2f3a3b805a42a4fc19b228c912"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/stepback/releases/download/v#{version}/stepback-linux-arm64.tar.gz"
      sha256 "61e7fc2003da5934eeff9418c1530c85d98e3bd6c4c1f9504bd20121a1db19c4"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/stepback/releases/download/v#{version}/stepback-linux-amd64.tar.gz"
      sha256 "a0fc1b8a301b0a6c8d16c93743a6161c228ba564a9f4e64f9856f6755969a3ad"
    end
  end

  def install
    bin.install "stepback"
  end

  test do
    assert_match "18/18", shell_output("#{bin}/stepback selftest")
  end
end
