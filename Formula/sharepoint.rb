class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.1/sharepoint-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "c25062b064bd2887db59c318d5e9d18d8dce1997a75f883cd3e43e8ff06a9316"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.1/sharepoint-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "a9bf33377535ef502f4c811c610caf847f6e0acca4785d6e09727a8908d3bea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.1/sharepoint-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f287a62b593e88b96759ea4200c974d583f617e85fc689f82797511d740223b7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.1/sharepoint-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2487eb10ea3bd1c7e133555405090406aab06a5edcf4cf42f3c71eef4d0b000b"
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
