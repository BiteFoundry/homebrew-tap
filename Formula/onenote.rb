class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.8/onenote-0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "763c10fe1511583632a0a124cdc48e1593969150d2abf449cabf2f859ba8968e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.8/onenote-0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "fc1efa0a00c17cbf7f118c7f256d1d48a972e8d241c6f56d76ade5eaecb9ba08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.8/onenote-0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30c395e11e8cc9a1d130ebf1851281dacf8fb06f5d374371746b5bd22e2a511d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.8/onenote-0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70d7c75c938201bde2fd14edf826178a6276c4ec52feb1685bc1b2f21a82a2e6"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
