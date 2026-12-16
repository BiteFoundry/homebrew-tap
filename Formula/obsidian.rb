class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.1/bitefoundry-obsidian-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "0892ccee75b81cd45f407f48fa136247307fa9b5cd54f23403abefd2a8936d8e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.1/bitefoundry-obsidian-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "fa3ba09aa6fed56627f7227402318fdea09f0353a8d3252d450e697053a7b040"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.1/bitefoundry-obsidian-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7182749de3a86c168ac2ca4ed1db6a71a5933f4893401b91164e77c59fd03f38"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.1/bitefoundry-obsidian-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f1c5515e84d22c9e5eb2a67b6693ed30e086ab3c8f6ff152b95be484e221ee2"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
