class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.8.0/outlook-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "485bbfa5e111a949c9bacda021567f263bcd46b09e78ee73915d49cbda62d477"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.8.0/outlook-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "726e2cc466a31f52ff278a4ebfb6d1c4f26ac3d96a4f7f77965133dd913b8bd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.8.0/outlook-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e63a2cf2e184fd5872034c9998a1da61c9b4f07d829533c09f3ba7e14c5ed9d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.8.0/outlook-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1af292b526905953562e8dfa9655c168aabd965a633d7656b5c4d4cb6b4de464"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
