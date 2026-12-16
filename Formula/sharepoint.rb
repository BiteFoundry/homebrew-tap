class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.2/sharepoint-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "2f8d159ef9f15ea34b4249240a98d688973efbf717795e20b561dce4dc962c69"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.2/sharepoint-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "ce0167be4c9438df100a525284a16f86146c8c741c8e4812eba05ad172922500"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.2/sharepoint-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c44d4f5dad54048aabf35fd2fe984260b4753bb50a585ad878b45991f2f8deca"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.8.2/sharepoint-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfc73562163eca32d13b47f8140009778620e94683942959f3e37fdbb93d86c8"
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
