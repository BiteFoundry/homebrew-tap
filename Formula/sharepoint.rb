class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.4/sharepoint-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "6cbd21be5862674d695c804dcccc26fe490ae786eea2b8018bdcc8a719a5f5fc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.4/sharepoint-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "569f387a731c435eb8a853a256be7c5ef47976d8016a4fc19e99bb3be2b10126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.4/sharepoint-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67546f4f1955daed1dcfea2e5b8a288cdfc87f402caa5fb1db0c313c1510965a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.4/sharepoint-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b78e26cec660afda7f5f470d8a511e5d5a28688d2f3844726ae951851866873"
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
