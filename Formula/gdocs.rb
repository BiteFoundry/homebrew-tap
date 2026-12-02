class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.3/gdocs-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "706c0a9d29de4a57a35135ef46251849e263439423d1d0de792a8f8ca85ce85e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.3/gdocs-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "a4323f8dfeecf62dd22047d5312a8ae1cc323bb6f81cca898de04bdcdab99ebb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.3/gdocs-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba1357aee44605bd87e3e8624457b2769b23e539f7808bfac8f092582b192711"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.3/gdocs-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14939e937b4ec7cdd16d137384e5604c5715ae00bf93cf14312d9dce455547d2"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
