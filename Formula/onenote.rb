class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.4/onenote-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "869f50b653b4ab9c5a2ab27a3c8fc9287a1b0059ba20f2aac150e2f5b35667c9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.4/onenote-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "4c535f089ed7e5ab10c5715de4e165981ca5033f135a56e2a7b9fe0841380eb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.4/onenote-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52fc7b0f0bfabe3a793bfffb18f4be20c17bff6a7e175975cb9aea2e46df92ab"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.4/onenote-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b393ad221c98ccef0a9e8f27eae50585edfb05ae8bd60268f07229c912fc0bcd"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
