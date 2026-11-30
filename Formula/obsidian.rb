class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.1/bitefoundry-obsidian-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "486794ef3df326a8ee195b6f224c72635effd093f4e2c77f714979b19864b386"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.1/bitefoundry-obsidian-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "ed947da93482b9824bbcfa84ae4051ad3d0d6bd84b7cdf7aa5def30dbacf169a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.1/bitefoundry-obsidian-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c08f35196f9be66d57fefd9e0017c8f6aeb9dc663847c883400cde27458b760"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.1/bitefoundry-obsidian-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3df39ea39a87d4a3a651d541e1107376c8d01f1db88aef2e0adeaff716942aec"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
