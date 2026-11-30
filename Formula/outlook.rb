class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.2/outlook-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "826ae5149a8ecf3f2347a0cde423c13329b75622f4960adff51a4693e96c3284"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.2/outlook-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "040590677044b52f00d40cef686dfead80e18a44f645790b0be3ad96fabc93c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.2/outlook-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25372f521d0db2eca95c61c59f9d136a49658fb4803ef816f818915d79b1da5c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.2/outlook-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f470d1b26b97553afa11cb4ee5e31f09776e67ca7d3cbaceb45af3466a2f4ac1"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
