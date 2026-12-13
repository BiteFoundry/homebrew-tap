class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.14.0/docx-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e867c0361b48275e50261f4a137f198418f4457ac094e7adf1a3077c47308cb"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.14.0/docx-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f1344e5f0b77118c738d191803e0f6f06ca7d3631ae8368506acd279eb15ffc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.14.0/docx-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2af98d4458f71f7ff4b0c3f38b3d4a307e6e74a1704f02e1c93c70d9e4c8d354"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.14.0/docx-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce9fe7849aaf77fac322addcad5953950424d9be8a4163cf734b4c378f33790b"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
