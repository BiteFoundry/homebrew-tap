class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.0/onenote-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "7842aafecf911c07ea75b6464c4cef02d9805fe04272c61cd9332b82c9e85062"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.0/onenote-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "e63d85c614f535d9914083e4ff883c1bbd076c09730278e0b7212e5da6586dae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.0/onenote-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bef9a977bdb9c4f87bd13a8454f026a5a68f7a9146a42c93d517a206be84ede8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.0/onenote-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10280a742d755aa7253099bb389b5c90095eb1f15917aa5f1c8c6850ec4ae349"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
