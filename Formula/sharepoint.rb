class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.2/sharepoint-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "ba9b168eefd162fe0120cc80c309325b0d4bff2dea15b9da8b4f3812c5b3607b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.2/sharepoint-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "18db196ee38887c5bc9337664fa5cbdc5bd37bf74528b2de147ec7f9a3b239cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.2/sharepoint-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ae3d2acc7996a2a9899a623ed2671383ad9894a0ef5019706f2c8c5d24a5a01"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.6.2/sharepoint-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a42f4d92ba3ed3b94d454edab63fd259b230f172a6c34ba6e81b0030f14b565"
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
