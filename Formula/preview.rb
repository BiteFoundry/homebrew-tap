class Preview < Formula
  desc "Terminal previewer for PDF, HTML, Markdown, Office, SVG, images & code (TUI, CLI, 5 read-only stdio MCP tools)"
  homepage "https://bitefoundry.dev/preview"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.1/preview-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "b818b9f074a45c289dc699173eb51e95e4d6777b02652747cc2cdc01850b7e2a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.1/preview-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "1f5db950858a22373d7ad08ab604392e1d3fe79b536e4a8f3993934c5f0e7e06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.1/preview-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "263fc5110880de6a6aeca0708ca23d0128fa886f2435fbd73aa1e7bbb4b4a6cd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/preview/releases/download/v0.3.1/preview-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb73ac7249bb7404d548f809561fa6de5b2eb65c87a3a0d13da8d43bfa95108a"
    end
  end

  def install
    bin.install "preview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/preview --version")
  end
end
