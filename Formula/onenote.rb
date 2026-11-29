class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.0/onenote-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e2525816ff69834301185a27c8c8bd6b395c5b1a1d9f1b5de536cd45fdb7b99"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.0/onenote-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "796501e4fc9171d412fd007ee1ea11e777a97e98c2e0a3ff39ecbcbe353c34c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.0/onenote-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f025364cc41e54609654ea825324ac6e65bce48c234420aee1049bea6c3513f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.0/onenote-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b068bfd9a794db5b48ad44eeaf7023a7ac3767b72502158d7f14b55babb2e38b"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
