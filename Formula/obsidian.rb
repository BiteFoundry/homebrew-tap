class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.1/bitefoundry-obsidian-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "52c4946095500099d32557daef1dae929b52f7e0ec70860cc00fb3237db18019"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.1/bitefoundry-obsidian-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "fafe3b919f90211c0e7ebe6fbc33af2a18b13c48bd5a074de3b40a622ad1b916"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.1/bitefoundry-obsidian-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d8ab2097714990486449faf82249751c05d52c47ac2b789fd4e7809caf8dff4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.1/bitefoundry-obsidian-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bebfa0621c960c94261bc4a452eaf2e05b1ed59a500f246142175d35f7f8f74b"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
