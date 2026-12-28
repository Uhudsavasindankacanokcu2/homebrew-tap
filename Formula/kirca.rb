class Kirca < Formula
  desc "Headless SPICE circuit simulator, 45-deg mitered 2L/4L PCB auto-router, IPC-2221/2141 DRC, and KiCad 8/Gerber engine"
  homepage "https://github.com/Uhudsavasindankacanokcu2/kirca"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-aarch64.tar.gz"
      sha256 "cf22a05164ebc9c82169e27d862d95e0e222dfbfce81303ffc3557b535b67493"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-x86_64.tar.gz"
      sha256 "db64f96615ff2f4de7deca7e9e620dccdaf1cb6d91378a1574c9980534b9c8f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-aarch64.tar.gz"
      sha256 "0d8954b6ba6dcf5de2ecfab5549ba0b0f37e26e0c06f7e9915c59b57baf81659"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-x86_64.tar.gz"
      sha256 "5d60ef4df81426acb71247a91f3018b64d5741f7a521de91e3ac99399122b5c8"
    end
  end

  def install
    bin.install "kirca"
  end

  test do
    assert_match "36/36", shell_output("#{bin}/kirca selftest")
  end
end
