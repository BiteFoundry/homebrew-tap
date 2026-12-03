class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.6.0/outlook-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8b955ac6babf2f6b2fc3e6d48c4debf96e4f0aeeb83ffae23864d2b8d13d32af"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.6.0/outlook-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "36da9315acad97a1dbbc1b730118a2e68bd0a31b535d0011db66ff4616c42eae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.6.0/outlook-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17801587fcccf37a61a626749fd3cb300ccdd6e94fef2e4c3856b86092b68a97"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.6.0/outlook-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3797598caa49ee482b1ec9ab1ec6eb97134bcd1411b24230c934e58a0f1150ae"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
