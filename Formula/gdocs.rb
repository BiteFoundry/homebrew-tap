class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.8/gdocs-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "888cd2a78e17feb0df0a4d9fc107a6b3e5e0ca74fe040b6200bb567d967f98f1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.8/gdocs-0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "34e0cd30e9ae3bf431b0b68e81e9fb34d0390cdbb77f3dc73a46abf235df6283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.8/gdocs-0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be4be3fe6ed616f115c67dd1b72ca75c0337d0faf62e58e4997824e37d5d4391"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.8/gdocs-0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8762df041c0c6134adc0042a9c615a52132d049329af47d21e0b35a03e6a0a8b"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
