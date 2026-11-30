class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.2/onenote-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "a5d73a2ae7f71c94f07cdd0ce83e7e7eb446aea78cb9b0599eec0f0502254ab0"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.2/onenote-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "17dd7bc33e19471c65614934db6c62c6f9e2e9e0a6015f342f868f682ec67555"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.2/onenote-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d942d1833c2ff205ceda7df2dfe771f20f21634774b9ba18314580bbe066075c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.2/onenote-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d0da8baaf786f8d1b34a542989af1d0e9cf4884c56bfbcf72b5fe1747f8e6c0"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
