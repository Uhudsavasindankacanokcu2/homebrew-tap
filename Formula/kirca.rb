class Kirca < Formula
  desc "Headless SPICE circuit simulator, 2-layer PCB auto-router, IPC-2221 thermal DRC, and Gerber/KiCad 8 engine"
  homepage "https://github.com/Uhudsavasindankacanokcu2/kirca"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-aarch64.tar.gz"
      sha256 "4e33ade05e0a69db382b72a7dc1d31fdc3780d9f57f49631fc7950b714777f87"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-x86_64.tar.gz"
      sha256 "1278404cc49b2fac3a71d96140aab4d32be3d5291c216c91aac0c557ef47d458"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-aarch64.tar.gz"
      sha256 "11e45fe4bf54f0b56325df88d31c954564d79475537183427cf9fef49f1aaaa7"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-x86_64.tar.gz"
      sha256 "34aeef57666c18a128b361717c8a2db905c8a7a10a2df2488240abf09f671e03"
    end
  end

  def install
    bin.install "kirca"
  end

  test do
    assert_match "32/32", shell_output("#{bin}/kirca selftest")
  end
end
