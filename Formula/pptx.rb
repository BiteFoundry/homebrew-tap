class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.4/pptx-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "57c600b2935bce98a081d5d737095f9cb88cc5242df264ee10a5aaec7488041c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.4/pptx-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "5ba50501da25c30f5f7d1ea397be35db9c7da2ef1a30875c49ba354a812a671b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.4/pptx-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "febfa9df2760aaa74a4636b998a8ce7ce69a6d532a6493cb6deb7d4f1a4f5bed"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.4/pptx-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e69717589bb30b298c017d418893d576aba3cd911657dcafffd857beeb3f2952"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
