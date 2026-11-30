class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.0/sharepoint-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "40288006db8b5d0d5d9b880919ab4dfb0ba112c449404592065f2294c688f7d5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.0/sharepoint-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "e9d4405fe551af736cabb3d22a939d061bb1a551f025014c0f74901d2ccf3536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.0/sharepoint-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a92b23637a1bea08a28ddc29ddd8eb9e80800f92bc62b3f0ef6d0b4ae34498b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.0/sharepoint-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d70cbaba5cfb6864bad60560e000e32f2c7a80bd8b4230a319d841a28486de89"
    end
  end

  def install
    bin.install "sharepoint"
    bin.install "bitefoundry-onedrive" if File.exist?("bitefoundry-onedrive")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharepoint --version")
  end
end
