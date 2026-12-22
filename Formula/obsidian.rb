class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.3/bitefoundry-obsidian-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "3a9aad8e7ea6c99102cc87f7856296a75d6f7ddade1a704e91a7461c078637b2"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.3/bitefoundry-obsidian-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "519db781d47072c84f9b1f282de2602d0a93de3fa08adb95f29fe2eb4fdf8820"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.3/bitefoundry-obsidian-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9d253c47d742e0a42fc87fb41586e2db9356c24f354d92caea49bda9f4c0933"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.9.3/bitefoundry-obsidian-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e19b090a26a6dd5ed316652afbf891c91a1b444035afd8c8261d8105c6bdb0e"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
