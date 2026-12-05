class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.0/sharepoint-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "47171570b1da58a9573d41e7d93d6fa54ba8019fb9750d868e2d875751f5b958"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.0/sharepoint-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "69a50979ab4595eefbad8efa3d7ab94b6fc5590c6a00ce401cee7973ee0c98bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.0/sharepoint-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24cc32fe8afd8ddc4de7b2d171e07ecd9c06649e67efeb6c4518aa68a10db046"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.0/sharepoint-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4a51d7c936c577ce2f9528c2d5edaf51bba0bd1af40834841c579f66784125f"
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
