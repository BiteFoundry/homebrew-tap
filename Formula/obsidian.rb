class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.0/bitefoundry-obsidian-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec8d20ee1ee03e961f18914edfd35230558eb91639e1c4c8d48fb624f25bfba9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.0/bitefoundry-obsidian-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "ae5443f15abec36af322c902880866ff0afa1198cf7b721d779b0986d5c5956a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.0/bitefoundry-obsidian-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c92b57311a7c210d496513c95b243901e9257c715010aca07af6ef42e324d94"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.6.0/bitefoundry-obsidian-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6322c1408a269292a92ddfe64b5b22f6d179594cc4c6bb877f3d39c6cd416f7"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
