class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.2/bitefoundry-obsidian-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "d02cf3ceed13d484a3fe8892f6b728b324def3f7fd6168c1156714149fa5c76e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.2/bitefoundry-obsidian-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "5d7044f0281bc1e574abdd1d870f040afdb0f01299f1feeb5e76beac188a290a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.2/bitefoundry-obsidian-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91dbe0fba88db184c3645e097c12cb8251a04c2187e8188c6e2f73abf57d289e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.2/bitefoundry-obsidian-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "818387376eb965890bdecb7e5d39ea3c99d61570f03851629afd09aed83af94f"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
