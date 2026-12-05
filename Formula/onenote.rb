class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.0/onenote-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "3d4120dfadba37d8dce9cf96c43fb190e9ba93075e647a90adc886fdce93c834"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.0/onenote-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "76362d38e002419402e5a3b2eb2af6b75b4948f5f941e9762b26676718174d08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.0/onenote-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19884ca37e43d9d97cfcbfe025c9c393f0ccc2fc7e11270ec80b8b9bf0da2ced"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.0/onenote-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68d108dcd80f399e3f532d1683405372966207e97c1dc1fcd8c9d39901b8d359"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
