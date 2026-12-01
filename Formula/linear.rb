class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 38 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.2.0/linear-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "22c6538984e90e689e37ac06d26fe478215818673f26e6347e2af9f47d999f1c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.2.0/linear-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba8f015eebbb6398d5a165a5be5870f0432f13f79bfbc40616aef47b397cf7c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.2.0/linear-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2c7d29e7679ad814b95f0e8d77fd8024ed9ec0469bad61ebe0dbd8a47214ae5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.2.0/linear-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28160e7fdd942208f1d5e7eb04032d4397a3483cb326b4232302f240c1b4c0db"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
