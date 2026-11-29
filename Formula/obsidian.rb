class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.4.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.11/bitefoundry-obsidian-0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "4ded0de52d36cc8fbf2f7228ab11a78489b3aaa3e21ff0fe636b0a6d42915d1a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.11/bitefoundry-obsidian-0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "fa32da7b7538d55eb0c02f31ac1002dc2dd59f13595d88193ef517a5de5d93ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.11/bitefoundry-obsidian-0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06d2b88c2672f8ae2cd0d1c0b228db36187eca80b7dbe91cad7886b18e52fc22"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.11/bitefoundry-obsidian-0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3383cd6fb817065c08d87ff6c6b57d43f5fbae015e4cb1039a8607c6bc96652c"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
