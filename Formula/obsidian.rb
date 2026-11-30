class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.2/bitefoundry-obsidian-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "3bb1123adc9b19e43a35ded526d32faea5d622f169b6dd8f2111c4f16eb4e4ba"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.2/bitefoundry-obsidian-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "5a8597b027a1f9de3bfeb9a6b2c7acb08183cb9a25406238134ad622ab1168bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.2/bitefoundry-obsidian-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01ba0fdc5c4f8fe8189067687cb018259d6960ad9e0fd686a691238cfdf8f17f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.2/bitefoundry-obsidian-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcbae2a3e3a7f69adaaec76a20ce1c9e4e70d10e7b3712c52c719adab8bb1197"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
