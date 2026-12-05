class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.0/notion-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "e804de95276f4efada7aaf8f9ba54c35a532d18631022b74a4c8e26f5a776180"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.0/notion-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "d33c545148aadf980af857cbb1c0d50a7196f21304a6f76952bc3f69db7e9ed9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.0/notion-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8ccc3b63f1edcc82cdc5cf97016adef0b8aecb0ae4c6556b2a0e8bde3ce84bb"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.0/notion-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cdc052d5e37ffed1dcc4de3a41e2cd33189052756c83b9fc60159d8ee8f2d052"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
