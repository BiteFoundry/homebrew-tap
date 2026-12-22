class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 22 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.3/notion-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "b6a22560f39d1d26802676340448eeb7a33b2d346784d6911089f74e70b3c544"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.3/notion-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "6fd5576a7d5d13a7f93b25bb28a5cacc202decaa7661e0efe183206d62e85a4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.3/notion-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c41b0db5c71fed1317b48c2052717db4323d513c491e96be1cb8a6a8571f92e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.3/notion-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ad0373e84aa9240838617df1b07f176249a75388a039afcc56cfcd69e5b9bfb"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
