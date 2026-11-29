class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.9.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.10/teams-0.9.10-aarch64-apple-darwin.tar.gz"
      sha256 "a6be98b900ad8d4e25e1daf77b0c0f9dca18870a0852e271885cb6f5b2a0cb35"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.10/teams-0.9.10-x86_64-apple-darwin.tar.gz"
      sha256 "39f0a83ffe43d3dc67104ce9a4f4f8e8406ee3cda7f7d5fa86d7698f7e099e2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.10/teams-0.9.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4620d6cebed0c111125382c0c8d18500a92c75d36fabcab3c51786d756fdb6b5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.10/teams-0.9.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ee217876716c8ac9c5e83d5934317a81ecd03a33a080218d551f6b89e343620"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
