class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.3/notion-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "a4feb6b8404cef0351a6df57dc816deefefa34f79dd3c74416fa61a56c609a25"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.3/notion-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "864115f4540eff2c8faaf530d3600a6c7b733bbc2eac9119cee068199fb4b76d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.3/notion-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35a40962aba9fa6b8d4c3cf946a797035f45cfb0235d7b8a642f74af6b606a1a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.3/notion-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8511770ffc25ac3914267cf08caf77ac347047c2411d3716bd378fe5f7e6e6de"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
