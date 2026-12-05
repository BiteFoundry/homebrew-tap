class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.2/sharepoint-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "8becf58267c72c462d5d7d7093d5ba9adfebc8683ee70260605aa5047c5fdde0"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.2/sharepoint-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "d159f31901619895767ed6178c7bcae0436614d247e2b048a1fed42f9bfa45b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.2/sharepoint-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69e5818784b968974add2c206f366760d92119f415c78b16d56200f68e0caf33"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.2/sharepoint-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a459025454ab367b4fa1ebdcfe447ec0448257e8faa9e98aae47c635546e1e3"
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
