class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.3/bitefoundry-obsidian-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "b2ed29cbee3e8e96763ee8a01537f3c7afa06c511c7de540436e5cca80aaea86"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.3/bitefoundry-obsidian-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "71c07899ea38f468b468c42dca4579bb54abc585b24de7632aea8cdb638d4708"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.3/bitefoundry-obsidian-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8a16cb877b99ccc11d47913986341e761c11efd524c5a4818f6f378ec5335cc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.3/bitefoundry-obsidian-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4fc69b72b41695679615f09071159344f6f2b271e041849447ed9930079824c"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
