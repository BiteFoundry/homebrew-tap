class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.11.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.2/teams-0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "9d4058690bc02626b8be43c36d15ce7f08faf5b363d5c2b07794be5c6a30cbcd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.2/teams-0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "2dff2af32bb3cb3ec8ab245f6fc2d1c33af6d45d10befe8f74c7a1065eca3aef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.2/teams-0.11.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89b4dd33632eb6e497b863872671c8c1b30680a0e1f8f1b6497f795d628c1024"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.2/teams-0.11.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd01e8150b6484632c50bf9be789fc1b3424fdcfeb4d74d40ca8ceca31ff3eed"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
