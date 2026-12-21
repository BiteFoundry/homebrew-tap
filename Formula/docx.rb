class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.18.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.2/docx-0.18.2-aarch64-apple-darwin.tar.gz"
      sha256 "e70c427212c199daee92c3790528348c182e378fe61098837391b4032c1a1d91"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.2/docx-0.18.2-x86_64-apple-darwin.tar.gz"
      sha256 "0021f1f1f9e4ff4f192150578b372963db09ca130a58362df18f7606b17507e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.2/docx-0.18.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d49313c0f4cda1d96bf4585fa27146a77f6e077f3b84bda5faef41041108fbb4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.2/docx-0.18.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66e464b5435ec303463b2f7718f9c722c7a921eacbffd92f6c4aa9dfa2b7c7b5"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
