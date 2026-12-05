class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.0/outlook-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "7bd579ae13e485348a0deb5d34c94c9630a8d4a99cfd89a1cb793062b178cc80"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.0/outlook-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "e353cdabf848d9b7ecbf47ad603352d09cddb54e15e85e3d989e493bdf356fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.0/outlook-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edf16bc5e624d6cf9f0386c05e3e198685ba68196d6f7ad34928bd11839eefb8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.0/outlook-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5335a3e6d4142acd4f44692d9bc960b2e0e9f4cb1a3bba361dd46fd7ed464872"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
