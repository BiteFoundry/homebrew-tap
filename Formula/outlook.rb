class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.1/outlook-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "266c3e66e68ecddc96678a0597c14e7091603a79ecbbfa573761917e9cd0624a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.1/outlook-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "390fe0c7f5d91880cf113cee7357c52a54784f0736e070d92e02065db34c9134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.1/outlook-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7b1ab7a01cf1a84478d1170361b58ef01bf09e2f60be383ca6fd631ca5771c7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.1/outlook-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d54aec784977ff02c7642d6ab5fdfb91e79277472c28f83ec1b612416e3de123"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
