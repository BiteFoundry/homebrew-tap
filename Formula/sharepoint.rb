class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.8/sharepoint-0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "e8e05fab173dae8d950b151262e7ca53729b51897d6d002cd2da76245df6c227"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.8/sharepoint-0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "c5bebeb6e7e743d27e0fe7d5032a2119d776d0a67747e49c9bbc0dda5ef41eab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.8/sharepoint-0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "488065c28a216797a43f4097422850eea2db6c0db7e918b018a30fbd585fe46d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.8/sharepoint-0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a9faacea49b946550cd738bdfbd283c398dbee007e9922ad2ce0fc5dd17a9c4"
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
