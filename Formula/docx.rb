class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.0/docx-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ca688bd997ca4407de91ee63d0ea2a875b50cc9e53ea7067f5419fd5164bb7c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.0/docx-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "863c81475a8c760925e1e8a3ce144da5995da624af2977e66f63f468e374dce9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.0/docx-0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6c1cb1bee47bedf136118542db691e95e6600f5244d5a894364ea6b8ee854c2"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.0/docx-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f79fceee22a2f5e7c323852f0f38580ee9b8b57faa2d4c7811cb0340969f897a"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
