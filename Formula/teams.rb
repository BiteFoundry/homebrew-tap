class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.2/teams-0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "5a89f5e97d357a44e9fed2744542f07b7a7c0e190b8361a0e3d55d35c1f26f8f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.2/teams-0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "edcff1cbd404f52ebc497e2e363889adec1e039d038ff9cc1aae85f1298eebf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.2/teams-0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c22c69626d66ee659bb9f3bd5e0a2402f020760692395fff102afd209506365c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.10.2/teams-0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b71bff25636382b84fe68db69a5bc0897a5cf8b7edd7b5d36496c70e1e40873e"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
