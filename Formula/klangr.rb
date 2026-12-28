class Klangr < Formula
  desc "Headless audio DSP, modular synth, FFT spectrogram, and ITU-R BS.1770 LUFS mastering engine"
  homepage "https://github.com/Uhudsavasindankacanokcu2/klangr"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-darwin-aarch64.tar.gz"
      sha256 "977bb9a3551477386b5b4354971f80137e6c1f9f354d3dafa6192c24415865e4"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-darwin-x86_64.tar.gz"
      sha256 "277a23a43271f45aeb366dbb11be7f0534a03c7413fd086a9140109c03604585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-linux-aarch64.tar.gz"
      sha256 "fe5ad5df4487b49ff3c670817bb5b6a49dbb108ea61ad5e120f8ff9fac0fe358"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-linux-x86_64.tar.gz"
      sha256 "12528deb36e7ec2bfad1f7b7b98e8c5402a22b8fd4c16fcec8a1e304452bd56e"
    end
  end

  def install
    bin.install "klangr"
  end

  test do
    assert_match "28/28", shell_output("#{bin}/klangr selftest")
  end
end
