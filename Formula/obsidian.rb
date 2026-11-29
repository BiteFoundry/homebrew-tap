class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.0/bitefoundry-obsidian-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9994d7eb5da5ff77b828da22cae4ad2ab09e24dbfcb1f61ee0816e0ae86eeade"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.0/bitefoundry-obsidian-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "456964a7ca0fb7196dab1441526ddc35f443f441769881c5487d73c41734da1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.0/bitefoundry-obsidian-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "805839b9daf60f79b69d981b8957b99dbfea443f2d57f0de98a27ca50b646d92"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.0/bitefoundry-obsidian-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "802f2c67cb2d6ca94e36bd7a53fbf09b829b5c3196040044f8130de405b5e01b"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
