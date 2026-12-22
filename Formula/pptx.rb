class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.6/pptx-0.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "8c32bf167a002172148a735d34268dc68c58b98b66a9441b0980905e11a7d93f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.6/pptx-0.6.6-x86_64-apple-darwin.tar.gz"
      sha256 "0db145fc5faf2f942d4347c7f1ab219e08d5c71b3cec6463bd0f49f3c8800765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.6/pptx-0.6.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4de396c15a531b893f20a12aa53175eba7e4b0a26ed5b6edc1f03d06dd8424f9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.6/pptx-0.6.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eee8ae3e089a417797fd3946482c4efb1c6b6b5c12e9b9e253f5b52829f9c8a9"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
