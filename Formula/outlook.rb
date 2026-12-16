class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 26 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.1/outlook-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "944870d24a4cdfbba1701dc036d17a3c9a81f11a6cd1503f9192dbd7d9269091"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.1/outlook-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "40691937a69a0f220e2f463c93884d4069e81c3efc8b0e9e19c586f63bd98abf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.1/outlook-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9cd28878397e373e5807d5bfafbaecb230dd37f956557bab5e7500d4448b7e34"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.1/outlook-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6f93c39f9411c02e60a38040990ec221911c62dd475f29e24c7689c0537f0ba"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
