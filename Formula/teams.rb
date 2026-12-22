class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.3/teams-0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "68e348fcc784c6068992927280607b88e1b036ff468c3a2164ac4a0d54adbaf6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.3/teams-0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "0310abadf1f68a342682fa276f9c990a27d111645cd6165db595d6140643219f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.3/teams-0.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a53f66498654e307236d58c4e60b7ef24f55a3135c4f374b729c2f9eadedfe61"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.3/teams-0.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3c3b41d17f2ede63785bdbb5f525bceb6d6424a9f0bbf0d2ebb5fb8521f919b"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
