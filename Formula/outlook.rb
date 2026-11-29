class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.2/outlook-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "032f2b98605ee25cdb0a528559b9106d769f7fa3343f79391d33c1912c6980c5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.2/outlook-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "08ede9279ba12a1851f0db8f6d4d55390b01a9d7e63f01fefaaf1996853ba1f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.2/outlook-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d177c006beb11cb73d4bb054df954b8a15106fbc835af4a770cb661baa944d3e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.2/outlook-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "858036fcfbd4c5f9a9455d13ba15f48116ac6a028440f885cff5960c34fe2155"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
