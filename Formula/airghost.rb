class Airghost < Formula
  desc "Zero-root LAN, smart-home, and hidden camera privacy scanner"
  homepage "https://github.com/Uhudsavasindankacanokcu2/airghost"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_arm64.tar.gz"
      sha256 "363536a9ddace9af3b01928cdd0d35137b210d253e055d532d18ecf68f79704c"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_darwin_amd64.tar.gz"
      sha256 "2b047412ef0e15ba732534dffb65644b1349a48fac21301ec33a90b0bc863331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_arm64.tar.gz"
      sha256 "c7ca48c865b2a31f54a399e5fe46de55a5a4e19a13be500f632ebaf61dd4e9bd"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/airghost/releases/download/v#{version}/airghost_#{version}_linux_amd64.tar.gz"
      sha256 "040161e4ed8b69fc77ffda597729c1873d0042e885547f93fc4b0b79e6020a27"
    end
  end

  def install
    bin.install "airghost"
  end

  test do
    assert_match "airbnb", shell_output("#{bin}/airghost test")
  end
end
