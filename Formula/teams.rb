class Teams < Formula
  desc "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)"
  homepage "https://bitefoundry.dev/teams"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.1/teams-0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "072e3e43d2cf9a33fd0c80a21705a8278a12ca2c520c09bb5a3fee4bb44817cb"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.1/teams-0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "8fb7145a75cbc391231a2b501e29a35248932a6d68cf577d4c9eecae9c6ec1ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.1/teams-0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4015d8ec55a89516a912af680d60763fa37a347220c319a74fec79accc91eaa"
    end
    on_intel do
      url "https://github.com/BiteFoundry/teams/releases/download/v0.14.1/teams-0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "caab2d1a1671c9071e16a11700ddde1d3b60ff7dbad739c7a1ba5b34ffe83c7a"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
