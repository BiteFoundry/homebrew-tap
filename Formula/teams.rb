class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.1/teams-0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "ca9fb1648ace8a88534ba78b38a684a8a50ee4d260ab77d11297e8454b5999c8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.1/teams-0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "1a8f84306b1394798b3ea6528ca55221f58e0cfe5961219ec23bf60930df2c46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.1/teams-0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f399638460d430e86ef8530e93b0df4eaa8002cd5a35a7f1bd5db64d8ccb8b92"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.11.1/teams-0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d667493c676217a8913f329c7210c5074f29f6e5bdefa8b0fbcaafc058dfce9"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
