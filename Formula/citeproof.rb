class Citeproof < Formula
  desc "Check BibTeX, LaTeX, Markdown, and Typst citations against Crossref, arXiv, PubMed, DBLP, CourtListener, RFCs, and OSV"
  homepage "https://github.com/Uhudsavasindankacanokcu2/citeproof"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_darwin_arm64.tar.gz"
      sha256 "6f2d5a2dbed9038f96989056c6608996eb68ad4450d6cc14dacdd5c0b00ecb26"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_darwin_amd64.tar.gz"
      sha256 "201fdd13466d96c04b06d1194b1a51522ac815d101edbc3503c5b29c100cbbd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_linux_arm64.tar.gz"
      sha256 "3373f1e3c8c42a8c93a123ef1a91632c89daf5ef7956d0852feef48c21974aff"
    end
    on_intel do
      url "https://github.com/Uhudsavasindankacanokcu2/citeproof/releases/download/v#{version}/citeproof_#{version}_linux_amd64.tar.gz"
      sha256 "3044569737c398b536b3dde203af48883fcc7027a48c31f2b62c59468a9d7a17"
    end
  end

  def install
    bin.install "citeproof"
  end

  test do
    assert_match "PASS", shell_output("#{bin}/citeproof test")
  end
end
