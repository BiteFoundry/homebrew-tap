class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.4.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.11/onenote-0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "8be1c858829cdd544f8e9d26d2ebbf75ec895d6d7ecfa4dcda2a8c3e8a812b11"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.11/onenote-0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "c77570e5a2b4e8410090b8c365a623e99da5acc7d75a90c58cc03d63fa1f394b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.11/onenote-0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "937f5df4340859a95f23242a768c568ea1bba293ff013134ad55c3dc317cdaa7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.4.11/onenote-0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8caf2dded867227de49e29c5e661a008d5c0e3ecd82e5b7a945333b19044e301"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
