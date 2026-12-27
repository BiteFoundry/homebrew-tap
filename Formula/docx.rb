class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.19.0/docx-0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "49d4f6f06eadcf8371190b1ddeb69d72c9487806e033a1a362393a7741282361"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.19.0/docx-0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "67fde2607366506d352d7e4fa4d492cf3da050a9b89acf231e795feb0e8fba00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.19.0/docx-0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8e9344be249df82c8058908bcb7d32b51a339b6adf8ad9a8725e7a8881cfe58"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.19.0/docx-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6d025895047056ea1cfa1810bcbff1e1fb9d3bac736a2ea7925b164597cebba"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
