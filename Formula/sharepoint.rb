class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.4.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.9/sharepoint-0.4.9-aarch64-apple-darwin.tar.gz"
      sha256 "5370fde2451f03f403ddbe07fbf5c8a469dd498aa8438938a0f56d6e09790250"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.9/sharepoint-0.4.9-x86_64-apple-darwin.tar.gz"
      sha256 "8f5bd4d945a17bd67749d6aeb933f813f8d4bb92fc43b4d2f6689f7449261ae7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.9/sharepoint-0.4.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0d12d3dda0d4ec89895ac2d49e7f977bb833832af19e789ba68086286fc62a8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.9/sharepoint-0.4.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7a88e0eea3836b7ea590c3f1282c614db3275cd21b0764754d71adc35cdeffe"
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
