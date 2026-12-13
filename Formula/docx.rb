class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.15.0/docx-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "482c82a85c00f28c7dfcc407b9a7488099e612ad96b3df2dce5ea24fd94ea036"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.15.0/docx-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "20c5d2e890dd2e6b3a72cf574bee490281567969a4fa5aaf413f9047fe57e123"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.15.0/docx-0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ad5588c8caaff7b31d835835ea36d3708488cd17f197ec82550ed489fd30e1d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.15.0/docx-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf53a584d910e4a6ea799513cc33db3903f8dc77dcdc12fb78b84dfa5f36e09a"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
