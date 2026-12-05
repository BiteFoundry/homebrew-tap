class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.0/teams-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "d0cf21bc5fdd0b6b89f1c4aba10d2c12b15e27c46ba8df1d67d4889577a7b56b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.0/teams-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "85621b1bd294945e084eb5df4b168dc84a32f8ee31d5a46488f4927c854de8fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.0/teams-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "299a4648a21a0bd07b6d3883a7fc5c97c0e205cb7f65d351f9e5d72ebf3b9944"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.0/teams-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e91f300e0276d263a447d5534934913d27f38df58e6927df472d873603a3f079"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
