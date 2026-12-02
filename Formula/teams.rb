class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.11.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.4/teams-0.11.4-aarch64-apple-darwin.tar.gz"
      sha256 "5df628d2f20cce17cc8f48a2891f9114818943cc94c701d080f959e0cc8de6fc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.4/teams-0.11.4-x86_64-apple-darwin.tar.gz"
      sha256 "402da0395cb60114c6f05f2a9b15c604ef36c94aee5f38f9a9fe5c89cc1f089d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.4/teams-0.11.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b08c80ad2f2f30ae67ade444c811f6ce87f06e2bda05e4ee03d28061c7c5279a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.4/teams-0.11.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b74475a66123c1f446148f99da30753e490860163468cc6eaa72956050f4ed8"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
