class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.5/gdocs-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "9580dcf7c731fa31c9fe709bb2f854c1bc9c560d82ae97891dc8e8d4b7db9632"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.5/gdocs-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "8df6d98b1f7cce1af8ccdad7f04581e6def15551e83b7c0e9d398fd351db7e64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.5/gdocs-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "756ea2437be8ed260db5f05f69dbe84cd0514f7289f620976fed2991c1544075"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.5/gdocs-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fec0cd023992ebb43c7d6d87732107376eeae99219f1bbeacf1e336506c548b4"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
