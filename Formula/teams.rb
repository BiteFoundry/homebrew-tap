class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.11.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.3/teams-0.11.3-aarch64-apple-darwin.tar.gz"
      sha256 "a3bdbebdf1fa8e5ee69b5d14950a48f2c3c6ea8439e6a59103ce099509c2bc4d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.3/teams-0.11.3-x86_64-apple-darwin.tar.gz"
      sha256 "d9fff46e95b9ca994e455f458fb70d67f474514221a42627fb1083b47f193ded"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.3/teams-0.11.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bae391bf7512b79e70cfe230b427611d4dd1fcedb4e11e35b23cfd78e03ad9f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.3/teams-0.11.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77f4f23d61743dbc9424d65c842f58683e0a8c78cd0fd01293c89f0bddf0cae6"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
