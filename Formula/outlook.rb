class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.1/outlook-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "63b53a28fb85249e5b285633c3ced27d233d8cc5d9078caf8b7515927310fe4f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.1/outlook-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "2eaecdb7862a8f0558de0c0fbf968b62244f0aa6c4ec7e135bca443a987eb0d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.1/outlook-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba94a0d4f65e5a8fb2a1727f81c7600d6846d2d5475b4531cdf55680c633755a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.1/outlook-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4721dbb2824e1142e001aa7512fe6077841fa2aa038e5ac34056974e7d11739b"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
