class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.1/notion-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "d304d943501501f1e797f7f031145d61bd4e3282ea272f2a95c340dca196cff1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.1/notion-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "2a09ae15c66e5b9e8271519104ea2efebd12ace45fa19b4cf723da4091320a63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.1/notion-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60e7a828aec1642e4d78bc3260ccdc1c71f5e77f15f1b69d2aea718426967f78"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.1/notion-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c860d8acb2ed7c7b66e8a62afd634a22549c213b5ff655a5893335cbd4e93ad"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
