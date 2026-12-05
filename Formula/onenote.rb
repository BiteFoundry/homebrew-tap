class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.0/onenote-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "29e2ff53d809aee0099b1032daa107f4cf5fa4e8c7d5b0b12794b294bfe5cec5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.0/onenote-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "94d3a3878da24fe4220fabeacb0046cd20ea4239128fa179e8eafcfdc7b8cd09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.0/onenote-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9597b4969b9ce46e8574d418313f8e7ed76dfa886c689d4fef602b1df4a305d1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.0/onenote-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a48e01e3643da811decbf964eccf6ef603fbff77a9d91ce32236c6917b847d13"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
