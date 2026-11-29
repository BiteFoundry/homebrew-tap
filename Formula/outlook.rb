class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.9/outlook-0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "82ea472d935c29437db9f4b8d3dbafbe59f7ad2d4bbd2517bf2fbd1d3e1e011e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.9/outlook-0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "deeffb8072cf7adacf9a27cfdf2778159ea7b00401722d08c7b3a5d4fc9d78b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.9/outlook-0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a8a068a4c41e89af48e5f59ded2100bff7b0d85564d6e2b0768b0b2bc17989f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.9/outlook-0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71d2f62f506ae1deb7838a4617996e011e9e41017c923a3353d1e0923bcb00c4"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
