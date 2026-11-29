class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.0/teams-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2e4fba8038ecda57d8594a753834010b72f8ee820d60bd73edfa6510bac2bce"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.0/teams-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "95b5cf0ee6ca643dfce8b57abeaf7b21b66a90e2c6ff014921cb9c7239e38582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.0/teams-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "829f1a1ee0f766feb3b94c1e84b5e920db3abc896d636f2d81ee3ba8b78c69d8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.0/teams-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0b858db952f5262abdc4b36c8939e142edcfeac2f1d954553e31dfe5f2032b8"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
