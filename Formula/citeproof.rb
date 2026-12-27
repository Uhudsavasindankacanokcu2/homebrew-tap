class Citeproof < Formula
  desc "Check BibTeX, LaTeX, Markdown, and Typst citations against Crossref, arXiv, PubMed, DBLP, CourtListener, RFCs, and OSV"
  homepage "https://github.com/Uhudsavasindankacanokcu2/citeproof"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_darwin_arm64.tar.gz"
      sha256 "0febb281ae59c1f606e0a06dfb116693bc0102b144da0dcd1b38058a66ab3911"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_darwin_amd64.tar.gz"
      sha256 "f7c50dba502d681d4f3926f781252cbf12c101b25b27b214d90313b9a66cca6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_linux_arm64.tar.gz"
      sha256 "0a60b903353a5ff5ad2faa2c7d37ae6fa205bfbc9ec4518188c5d3c2003b55f0"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_linux_amd64.tar.gz"
      sha256 "e7fc1c1acf6099dcbc81f427b8f0b9ed9f3a6adcfa333e208af9ca3a58cf03a3"
    end
  end

  def install
    bin.install "citeproof"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/citeproof test")
  end
end
