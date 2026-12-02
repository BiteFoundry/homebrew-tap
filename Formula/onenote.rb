class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.3/onenote-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "2941cfd176157c48c6da55e5a2bf705322d64243da33624911c954ed93837dee"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.3/onenote-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "35819d4aff9577d7288890a3ca7dffe4b72e8769e90ce32cacffed2a73a45208"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.3/onenote-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38610d4b7c1225d3698e10a75a9adb71fb7f3fac9c0c49f82f47514f7f8a8373"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.3/onenote-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1829be4a66148ace73d268bce8053275cb14d2534fb6d8e9d9c4dda027d2493a"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
