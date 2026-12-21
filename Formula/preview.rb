class Preview < Formula
  desc "Terminal previewer for PDF, HTML, Markdown, Office, SVG, images & code (TUI, CLI, 5 read-only stdio MCP tools)"
  homepage "https://bitefoundry.dev/preview"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.0/preview-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "78ae9cb4277fb28553aef26dc774bcd2a02206b9826020e13f735bfe8af312ec"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.0/preview-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "6467b06b3643dcedd048e739aa03f11f50d6ac056501e2726b83cef8f0dc276a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.0/preview-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20f3d466597de9a0b85ea36873e236a384ed28b8b7c807ad485e4860ef0bfa93"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.0/preview-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48c6019cfea140328111bf71165c626897f00c281af466de9d73948fd9343dbd"
    end
  end

  def install
    bin.install "preview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/preview --version")
  end
end
