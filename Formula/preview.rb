class Preview < Formula
  desc "Terminal previewer for PDF, HTML, Markdown, Office, SVG, images & code (TUI, CLI, 5 read-only stdio MCP tools)"
  homepage "https://bitefoundry.dev/preview"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.2/preview-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "b04edb730dba7421c0c1713c45e522a986e46d596bab698a9c4d58f509cb332c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.2/preview-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "9c019c63af52c20ebd19aa1a3bc9fbd0abd0a5cceb8a51da9eb4311d48fd8c78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.2/preview-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b416c348462bffec7b9840f9918abe4f85bb72f3231f33c93b08520ac06dc848"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.2/preview-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14e19c0738c909d75c294da5a7a23f464026f76594d88ae36b6a6ce8172dccb5"
    end
  end

  def install
    bin.install "preview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/preview --version")
  end
end
