class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.9.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.11/teams-0.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "a999b0458e32e9d1d87ce70f8598f37027d0bd68c5b381e4f0e255096d752930"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.11/teams-0.9.11-x86_64-apple-darwin.tar.gz"
      sha256 "a29ef569682e44c8feb094e8d561c2d5edd5620f2dbdaccba26299c73174474d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.11/teams-0.9.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a62f7b8a2687047f3ee63a95c96239439c31e3e2b82be9e154843e74202b4e77"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.9.11/teams-0.9.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22cd8d5795b053527687b5760d148dc6ff3736f2ef4cc86d323212a01c75b20e"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
