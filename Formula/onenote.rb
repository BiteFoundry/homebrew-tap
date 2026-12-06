class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.1/onenote-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "62f198ca51cd56c9076bcdb6cf08d8585f364efc35f1b73e1061337e4a8075bf"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.1/onenote-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "d377ecfe2bc08239b958a3983fa5ddae7065bb33c0fa55f5259584df1dcccc33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.1/onenote-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "262ee686ac5281267af5d486c705f8c4e30357ab18f279324917446d6c723f8b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.1/onenote-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b17759f00db0daec28287064611d8c08e050b120c588634fd56c0ee8b03aa5ce"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
