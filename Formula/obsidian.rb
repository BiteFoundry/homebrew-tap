class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.0/bitefoundry-obsidian-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "09a3881eaf8503c3652f2af7d5d24daf700495062eaef15757c77f15051858a9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.0/bitefoundry-obsidian-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "09461621c67a7883bf132a66ca13a676bce71a53ac4e3749e05f78110fe3c3dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.0/bitefoundry-obsidian-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a057866cf227d29b42847a282d6d8ddc352114383f777028d0f13bbbfe6fce42"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.0/bitefoundry-obsidian-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35f78d48c42fa9bc604ac0640f4a5c4ea3b37ed2760e5b508389e1e32dde2707"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
