class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.1/docx-0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "8d217159dca59e184e76bee6a46c2fa47f19b5665dbf3626b377ba0c0e69b2a3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.1/docx-0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "dc1c630b6f05e3e89e6470d5f489fa97998ee39696b8544c1f5ba0669e3f71ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.1/docx-0.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "837eac3e9c5b0536a8ef3f26fb481320764211a76e2edbaceef70552e385d2e6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.17.1/docx-0.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb1e6543420b066bb4c9c5105bd081e9eb6e1b29668f98febac4daccbe1655a2"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
