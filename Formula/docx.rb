class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.18.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.4/docx-0.18.4-aarch64-apple-darwin.tar.gz"
      sha256 "98013c9a236dc8f5e680ba10efa33548144be9574d002258ddc931574d4c5108"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.4/docx-0.18.4-x86_64-apple-darwin.tar.gz"
      sha256 "c21eaf03ed5afaf28d13180a29f04d150d1776565db9e136192ea31f95c32d4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.4/docx-0.18.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8e656c87ef8966642dbd8e4810abbab22023d8954719f9fb70befab12d46b9d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.4/docx-0.18.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1754c10fdfdf0a1191fb7b5d107f7776bc9c92f74f936a1d1776081cd0c509e4"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
