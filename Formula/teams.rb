class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.0/teams-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "06132a24221fe81aacda1631b62d18a74124a31e82b10cad3c6e0b0b8ba5d9d5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.0/teams-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "a5d4ff01a2bc55d770351bb7a98b998900cf670e3226e95302b923f50975d4e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.0/teams-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b64b678d6cd3e905db483d993ccb05a06b674c56e1fe29ce1a9471c612ff8fc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.0/teams-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28372bcb54acdd65e991c7fd547b3a0fde562c9bbdfcbe9b41d8dad6d999292e"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
