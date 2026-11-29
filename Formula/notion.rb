class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.2/notion-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "d5121fc79ebfbf8fab216b8c830316c4b48eb757e464ade9ec27a1eeb9ab18c1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.2/notion-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "2ccb11c8c49636fc14471fb24eaa36891857b206cd5162bbe93a68177744af44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.2/notion-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5230bfba7f2abbc68dc97c226a6239414abe5c6fa434e9f7a6a7049f73ead806"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.2/notion-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "09a2309222a812cbe7e55e1fef7eeea751aec683f255d321dca4999dd21504c3"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
