class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.4/bitefoundry-obsidian-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "76f2521aa1c13622a0b96d641d2ab3882620b25b7b84b4462d3bb8c6f56e9133"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.4/bitefoundry-obsidian-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "0c01d4d22f73839150bbb19bb8b19c06460482de289b747f6f62ab9d579a0f63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.4/bitefoundry-obsidian-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa03902e48c13a8ea40be11ae5731749c1ecce0211df447c6b6f106460dec15c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.4/bitefoundry-obsidian-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "adb3c7d4f8c1da50b5fe085a338dc5aa8fd6d41bda46e65448e278b9e2cf90b5"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
