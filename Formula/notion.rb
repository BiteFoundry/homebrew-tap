class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.4.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.12/notion-0.4.12-aarch64-apple-darwin.tar.gz"
      sha256 "5c768ba4da46812b04922dffe2beaa8fb5ae183b120b73fc1d2c6906e5c6eb52"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.12/notion-0.4.12-x86_64-apple-darwin.tar.gz"
      sha256 "0af841324be0e5e427a05a77e7a30f308f909742c83b6dd7a27391107d2a7614"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.12/notion-0.4.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aacb505b5fdcd061f5015cd594db948e33137c8d82102277bc85899864c27b1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.12/notion-0.4.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a665a077f89ce9278cbd505ce23d63e4a230c35d90c06e586152682515a2e4be"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
