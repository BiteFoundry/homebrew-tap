class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.2/teams-0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "f7f4a034b6710fa9ad7772d0863fa99ef71d95797b64ca3413e8b27390063177"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.2/teams-0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "5704b86beb798ec24528db1734f0246e74908c8af3abd7587598075444e54ab1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.2/teams-0.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe5fb05035cff6b6675e68a8ffbb14cdae30f9558362910ed6c49696d3efc8c6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.2/teams-0.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39f5d8e6603839cb8095c1fdbfc8e4723e62b0c7f2bffa07b4703757e055cbff"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
