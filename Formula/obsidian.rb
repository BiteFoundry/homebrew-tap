class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.8.0/bitefoundry-obsidian-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f9f8047fbeee30f858960cdcf3637d2c791ba388cdb9b88521f1ce85b6e1bbb"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.8.0/bitefoundry-obsidian-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "626e113cbaa0b76f41287c20ff37d2db45c9d9852f3684e5419c05202ac0109f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.8.0/bitefoundry-obsidian-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e9359f5dbb1b6b7ee647b395af7155f542bb208dc071aaba120d08c052ef21d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.8.0/bitefoundry-obsidian-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "daca48e0e5e9abcc68098ee131300e57b325f49c630830a0dcba4f62c0e947e8"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
