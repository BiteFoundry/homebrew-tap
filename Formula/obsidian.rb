class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.2/bitefoundry-obsidian-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "8ae386f5a04f34fd278d23e204c4da9b0022f205971685f4f4b811f67685b80b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.2/bitefoundry-obsidian-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "4c7ef153b19e355785e7186455c64652bf80413ff18e8753f1925e42944d89a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.2/bitefoundry-obsidian-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c19ab37d58f799e452abda7dc6c4d21079512442de849c3dd6300e42a384650a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.7.2/bitefoundry-obsidian-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6a08e95ba6eb15129f911439e3d0e982ed190340a5b97b429d77c96e6cd5282"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
