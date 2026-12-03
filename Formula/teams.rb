class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.12.0/teams-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "5dbf083ce83d45dfc79c9eac870e2a85e525b377f82fab6b345c870314a012bf"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.12.0/teams-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd4f16d9114487c58ef4e2891034bd97fc11f297fe710b623dd8d0c7fbbef49c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.12.0/teams-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9aae1aa5ec57eafbbb9b9533ad9e67d25b66c84c8053be3a54ae67ba3549780"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.12.0/teams-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e9da1f0b2556fba619b769abca85a4fac67314432534392084a3cba33d250ae"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
