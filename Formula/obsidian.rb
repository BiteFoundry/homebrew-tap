class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.2/bitefoundry-obsidian-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "4834bb77c30244f7bd907d2fd43785528ee2d2ef752e79a0c26906df87d4ced1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.2/bitefoundry-obsidian-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "9e28e3e7a34927cdf04f58ac07541047b3f7abd845b73ace37f2d4bc41823bdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.2/bitefoundry-obsidian-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9e393044f011a006500b0beace30ce1fb28cf765c30b6d84f335060444e8dfa"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.5.2/bitefoundry-obsidian-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9d64bafe6a79143039811cf0a5355b1642243cf7420cf4f736b5bbc6a062021"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
