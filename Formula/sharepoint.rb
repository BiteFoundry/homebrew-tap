class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.3/sharepoint-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "3abc44f167bf9da86882d965d35e857756b193f9385fec3f3fcce62760423b9c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.3/sharepoint-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "1810747b1d943e43fe4f543de639954b1809ac5d323951209c8969c869685cb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.3/sharepoint-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d8d38190e137aa7586118e432e5e256685e423e0c668a2fcfde2dd60f6a77cd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.3/sharepoint-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50cddfb70026c2cdc7c25615d799a5e144f2b3ef2e3f5517e2308929148a087e"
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
