class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.0/docx-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "5c3b20dabf4f14c688e6a2c7096ffeb2e70f0405629c6d57eaf5390e187a0809"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.0/docx-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "03423810f51bc822ae13e061d35f4a5b315c4da4fed1627fc61a1856ca96937b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.0/docx-0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5893089d1c81b4a69088b087a596dd40025e924ab21caa0abe4771c9daa2eb90"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.18.0/docx-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c245b2c6427fd92afe5195064c83cfaf70850a5982d289aedfb824c323db67e"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
