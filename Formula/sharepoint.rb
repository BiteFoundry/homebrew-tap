class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.3/sharepoint-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "1ba5beb24c7a37e27e49a6bcc6655c47a34a43bda79e6327e9c7aa7a91ab6193"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.3/sharepoint-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "de84d810ae7e73c11659f92c4ecec2455f065b950314bd013df69734a24cf11d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.3/sharepoint-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b079afdfce003636ef49287c3d5f234f78b8544cd428398a44f4e86829be12c2"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.3/sharepoint-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1e88771d938b9b28934971fe0a8d69a2f87a21fdd9e9ffb7d5f3f7d1729c908"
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
