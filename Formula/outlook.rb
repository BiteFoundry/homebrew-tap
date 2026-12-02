class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.3/outlook-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "8cafb30b6aaa7db3714024cee4ef846f42714ddcf15172f056178bcd8ac3bdc7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.3/outlook-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "bff157b0ff47052b157d21b43838c3a89fc38dd8b6b7f6941634c53862b910e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.3/outlook-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28aef71a110df92c4dd456252fcdb5dba9c55cb3aaa6c9663e247bf189f8a5a8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.3/outlook-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec876398329d7319738832d172b0e9956fee719e0ce2406f0e6eaf6c91087f5c"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
