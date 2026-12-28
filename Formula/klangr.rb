class Klangr < Formula
  desc "Headless audio DSP, modular synth, bilinear STFT spectrogram, FFT convolution reverb, and ITU-R BS.1770-4 4x true-peak LUFS engine"
  homepage "https://github.com/Uhudsavasindankacanokcu2/klangr"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-darwin-aarch64.tar.gz"
      sha256 "6496107267ba9611419315be1abab5a6bd649cd4f360552b0622a34f94f0f67d"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-darwin-x86_64.tar.gz"
      sha256 "b11c02e9e95bdd900a9f6964c2c94b65ffb65425a756be0a9eade40944a72f2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-linux-aarch64.tar.gz"
      sha256 "5634c3d098208277780ecd4082e992848cb654482b2a434a9d893f6fac011638"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/klangr/releases/download/v#{version}/klangr-linux-x86_64.tar.gz"
      sha256 "eb53b5ca13fd66b0eafb361a2899c61149214ff6962142e757e691df3772bea3"
    end
  end

  def install
    bin.install "klangr"
  end

  test do
    assert_match "32/32", shell_output("#{bin}/klangr selftest")
  end
end
