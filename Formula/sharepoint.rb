class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.1/sharepoint-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "d22be56b77faaf5e08dbbea8240a7ab29716aba1112bfc50734b8994a9240430"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.1/sharepoint-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "5a14751501791b8c18b161d2cb02daa984982ee4680ba1e62ee8af512a6bbcb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.1/sharepoint-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31d60ed83e3cfbc20dfb680167cda5bdab24c58c240a10adda888986e2a7a5cc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.1/sharepoint-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9886cbc3853fc8ccdb5a4ed467c58fb50ff9dbd9eda56da905c4bf53e52c58d4"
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
