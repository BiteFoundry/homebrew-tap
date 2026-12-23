class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 11 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.4/gdocs-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "1ba78c028fce5244b339f4b9962bece0b3bf5022545ec4c4718fdaba7675c2cf"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.4/gdocs-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "9a0788229334d533b0061683ccff833113dd8ac645925323b3cbc0d1e8eb9ff0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.4/gdocs-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "822c9119c03451a10921de39bb26a058fa249ffe0b2f9690dea7ca5ced035cec"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.4/gdocs-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80a472c81e9350478e0e4c335e1f9440304874a0bb868e470834d771b6ab7504"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
