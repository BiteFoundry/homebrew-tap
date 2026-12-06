class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.1/sharepoint-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "46f81122df64bd52e29311cf124e2417164a20382bdb80ac7e0479ed9b11d8ed"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.1/sharepoint-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "fb2e8bddeba1c8d38ab4c0b17b0ec7ed0ab12cb7b1b910a3aa539dc4098436c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.1/sharepoint-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a69809e8ea5f5c2fa52ff41be6696886c856b42b57f9990b7f9f96836e583af"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.1/sharepoint-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc21f77481cdfe6b5d5012f8a60fee46ffb84462a98488b3c8921ef28240cadc"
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
