class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.18.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.3/docx-0.18.3-aarch64-apple-darwin.tar.gz"
      sha256 "6b519f8bfc0e479b29bed45abcafa43043d0ce1239258667dd3f81d65f7ed067"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.3/docx-0.18.3-x86_64-apple-darwin.tar.gz"
      sha256 "b18233ab6f9ee803324b9e563331fa3a4ab99d33cf3e0ea3790fca7a9476037e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.3/docx-0.18.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fde1502a6e0e4ba0753a09deebebe98b8af2fe6a52a4bfefd5bbaf5d30708fff"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.3/docx-0.18.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d5de4c34cb1a904a528782cc504fd3a7937ff801d105b8a2085e6648c950452"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
