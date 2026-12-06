class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.0/bitefoundry-obsidian-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "0c8fea4c57e4c83f05dcaaf30720516145908dbd5f77c2e684b3bf36d7e89095"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.0/bitefoundry-obsidian-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "102b7eb7f32e9b80b9495699e5a5507c57baa194fabdcc27be7d3a9e5f7273bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.0/bitefoundry-obsidian-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa6ba2f8909acb04527ad00fa5e9ddbca03c37b86def88597261d126a6fa9800"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.0/bitefoundry-obsidian-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cdbe6c116a6845a2234f58c198ef2a58542857d05e1ed9fa27ef3c26761051b"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
