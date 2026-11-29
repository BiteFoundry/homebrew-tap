class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.0/sharepoint-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "1b6cd01d15a6999f1574f00d3842a029a959670d03999e98c8a71dee8e416f0c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.0/sharepoint-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "995c42ecc44aebc6ab3c1035e3e9c4fd2bcf2369088e4932306ac452d560dfef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.0/sharepoint-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10d8ef29943d28cff49917240853d9a02b498b4e65870d09310f2bf8cc5a682a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.0/sharepoint-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24ca1d0ae614cf7c778d624ac5d4c9ed825d599f591d3a6ecdde6bcb9e917a19"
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
