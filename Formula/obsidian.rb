class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.11/bitefoundry-obsidian-0.6.11-aarch64-apple-darwin.tar.gz"
      sha256 "2bfe0567628a3e800ce0c59209913fed4ce8e1a00d42e0fbfd7308612e8ecdde"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.11/bitefoundry-obsidian-0.6.11-x86_64-apple-darwin.tar.gz"
      sha256 "1fcee0619e96733ecb439538ff778c6a395e8b5b10fa800f9d4585c9f5c653f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.11/bitefoundry-obsidian-0.6.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a73cf42f49cdbb03f948937b1b0d54dc1cd3ea02828703b9585fb572637b55cd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.11/bitefoundry-obsidian-0.6.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "739024765374abc03037ca8a496b3713b30a55b5a4e753cf1d8367335791de73"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
