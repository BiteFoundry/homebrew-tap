class Obsidian < Formula
  desc "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/obsidian"
  version "0.4.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.12/bitefoundry-obsidian-0.4.12-aarch64-apple-darwin.tar.gz"
      sha256 "4a48b943e266b22a1f849aefba58725fa3d9dac4191eaf2f4c3880aa4d258692"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.12/bitefoundry-obsidian-0.4.12-x86_64-apple-darwin.tar.gz"
      sha256 "c9d23cc1f3903a54e02c83be5d5753620784fefb0aab896e8fd317700310caa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.12/bitefoundry-obsidian-0.4.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6adbaae4d81c6c50a7f9f8d977b230cdc19441d2e99ad0f479be4a5b63a94d48"
    end
    on_intel do
      url "https://github.com/BiteFoundry/obsidian/releases/download/v0.4.12/bitefoundry-obsidian-0.4.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac93494a43ba43b08c0272a4fd3d90dc823420b3a9dad7b62db1bc893b2212c9"
    end
  end

  def install
    bin.install "bitefoundry-obsidian"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-obsidian --version")
  end
end
