class Kirca < Formula
  desc "Headless SPICE circuit simulator, 2-layer PCB auto-router, IPC-2221 thermal DRC, and Gerber/KiCad 8 engine"
  homepage "https://github.com/Uhudsavasindankacanokcu2/kirca"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-aarch64.tar.gz"
      sha256 "170a6307aae89b05b159794508c9e126732faa1e121a1146d3648f5e76dfcafd"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-darwin-x86_64.tar.gz"
      sha256 "3f32f0b61a2a6cb9f311334f9afbb1d29e0a4f453510a69cfd7c939da002d992"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-aarch64.tar.gz"
      sha256 "561eeac05ee1197d7e5bb21cfa22499772cdba8190be7af6c71327d3ff52bc60"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/kirca/releases/download/v#{version}/kirca-linux-x86_64.tar.gz"
      sha256 "2ab3d8805b37b8055a40bb479f35396785c695b4862876caecab13c4340b58c4"
    end
  end

  def install
    bin.install "kirca"
  end

  test do
    assert_match "28/28", shell_output("#{bin}/kirca selftest")
  end
end
