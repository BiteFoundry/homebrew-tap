class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.17.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.2/docx-0.17.2-aarch64-apple-darwin.tar.gz"
      sha256 "c6ce621cc056d387c497b41a18429f15db13f19abe919c543548e8364e4d1724"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.2/docx-0.17.2-x86_64-apple-darwin.tar.gz"
      sha256 "45a62bae3d712b82ae0ea75d1afe0a789abe41505cfce35eb4449e02aea59088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.2/docx-0.17.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d0f509c77031c7d983ee41b87f8f40fab94b8a2f80390e4d963dd92f179aa1e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.2/docx-0.17.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "683a06e38478a614d919b32cc10d0edbd0efda5c55cbd0b3bfa4c20a1b6e6138"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
