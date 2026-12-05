class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.0/teams-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "144327834974b166399d9c3e36f7494c761fba7485db75bc9441dfcb644187ab"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.0/teams-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "8fe713d747a16a84d488bd7893c722b9f9ff19399e2edffad431df103428d79d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.0/teams-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98ce979f29e534704afdec24a8f0054cfb49ba05a88b1df92c3c0f61258167d7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.0/teams-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d69acd2d475afc4bd973e9de270a356720593b156ee29f0f7cfdd6234f9ea6d0"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
