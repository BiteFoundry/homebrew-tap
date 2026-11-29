class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.4.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.12/onenote-0.4.12-aarch64-apple-darwin.tar.gz"
      sha256 "b3385a1292517fa50ba111f3608540c3676721dcdeaf5367b9b72613ac77e7a5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.12/onenote-0.4.12-x86_64-apple-darwin.tar.gz"
      sha256 "a365287388b085ad14f037a4b3b73c5c6f46c42c16e1a68b1ba2d81e0d03eeef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.12/onenote-0.4.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c53e988c0f111ad2ea86e38dc670508aee603f9cd19ed7a582922353cca03d7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.12/onenote-0.4.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e79e2afa05e4c6b61b80aed71f719702fd894a8323e3396cfbe63e77763706db"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
