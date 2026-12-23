class Preview < Formula
  desc "Terminal previewer for PDF, HTML, Markdown, Office, SVG, images & code (TUI, CLI, 5 read-only stdio MCP tools)"
  homepage "https://bitefoundry.dev/preview"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.3/preview-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "bf8be6f067113156bd246d315303ff755f2d251a95faef5ef2c4b37f34a00245"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.3/preview-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "dcaa2f1febb0cd2ea1c02a41952179e549a575b14a875be6cf61e89deac0914a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.3/preview-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e36e40d7ffe2bdd3455b1a8f176cff63ecac25e98314650566b182b04546808"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.3/preview-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff3cd63d6e40285589ce2060acb65121181d21019089fa84c2f83818e072a711"
    end
  end

  def install
    bin.install "preview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/preview --version")
  end
end
