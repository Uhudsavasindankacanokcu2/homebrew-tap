class Lifesql < Formula
  desc "Import mbox, chat exports, Apple Health, bank CSV/OFX, and browser history into a standalone SQLite3 file"
  homepage "https://github.com/Uhudsavasindankacanokcu2/lifesql"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-darwin-arm64.tar.gz"
      sha256 "342c28a6ba85cf32120e3980a04bf48655d8ff31c1ab88320f84e160099922ac"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-darwin-amd64.tar.gz"
      sha256 "fca59f0f09d523d3b3bde9b0704c3889e5f6a454f8d399fd295ad748552f5dc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-linux-arm64.tar.gz"
      sha256 "d02d0bbe209d4584553a044d65d328225685260ae92e791bc302c1d67f0b81aa"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/lifesql/releases/download/v#{version}/lifesql-linux-amd64.tar.gz"
      sha256 "5b2298fc671fd8117465104e1f153927f7a37bc25e8d248b40b33e549020dee5"
    end
  end

  def install
    bin.install "lifesql"
  end

  test do
    assert_match "21/21", shell_output("#{bin}/lifesql selftest")
  end
end
