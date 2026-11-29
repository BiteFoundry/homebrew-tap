class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.1/teams-0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "655265e8fb2354d2a182a62004ade301893e788d5883c9aa15a0fce8da8f41cb"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.1/teams-0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "dd036dd6e5fbacb75d430edde875ac5d2ce03608a759673f80d3888a22b5ff4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.1/teams-0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79508be8bd2dcca3ac815fb4c96344340f76a47ea86bb10d2404e41a124f66d8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.1/teams-0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73100eed32a91235235a445909af6e0c2d2a1591d99bd067bac0ddd3c7a9a70e"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
