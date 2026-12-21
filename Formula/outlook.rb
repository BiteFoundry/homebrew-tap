class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 26 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.2/outlook-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "f53804b80f290a27833b6f24b9bc894524893c9df2020f5b35e773ab268a4669"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.2/outlook-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "d0d193cad509f5955556e68f47bb5bfbf117c3a8af24295e9aac0a22b47d45be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.2/outlook-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c8cb20029650249a5f05e4a54b56c93442b9f4cbada710361f6abb7b8c735a0"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.2/outlook-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e65d212ab965c320ceb4456bcaf5edec068d80a52ba9b0bf1c63bbbe7e52de3"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
