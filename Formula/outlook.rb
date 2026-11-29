class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.10/outlook-0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "4f9f86128fb88d5bce07ad601b7630695c0148e3438a745a93442b956d89b6ec"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.10/outlook-0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "e8cfb140e8fad8dbc3c7b289f8fdeac5092ee5f4f9c6361834999c326e26828e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.10/outlook-0.3.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f09526aee068d4882fa7d9a1c4a0827f58cd708a359d0e0a1937bbc7e68f0ba5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.3.10/outlook-0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b6f10a7da0d6aeefc11723949b4cb2bf229f262cc9bb61b7ce020ce0b72ac15"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
