class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.2/teams-0.13.2-aarch64-apple-darwin.tar.gz"
      sha256 "f31c894c240e388055505464c6758bbee1c66be2a30d380e6cc5983df05a74e9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.2/teams-0.13.2-x86_64-apple-darwin.tar.gz"
      sha256 "08575a983f90ffad1236f4a803494ee9711897b9a55d36f49376412021137191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.2/teams-0.13.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3946b9e121b67cf03f38d065150e494ec2ceae132b676fde872f60af011e80e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.13.2/teams-0.13.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e0d3b40fe7b4e9b5e25646a7ef5a2af81f6f04762ba2b27f62edda80520c570"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
