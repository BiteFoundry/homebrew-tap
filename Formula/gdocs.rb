class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.2/gdocs-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "f9f73a03dd76c3a4fb29837cf1596c9b2134c35c5abe45f3e48e6b23749071bc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.2/gdocs-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "8c7feda35990aebebf440533083d04f1ad6e99b2b159e8e895597c8cb279384a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.2/gdocs-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f58d6b3a82d6af2713df05163bbd3b55fe8b43ad4cd7565deaa439da4cc12bd6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.2/gdocs-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb3d7b487ae03c0f1ed387776afe5e23d3bc872eeec679a2d44412d511a55f2a"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
