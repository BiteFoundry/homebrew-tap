class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.1/onenote-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "194cf24a57fab236a9920a39d5c39317db9706746ef154023503d39ffd5f60b7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.1/onenote-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "15a371529a56c2c5972bc02f764d1fabea0a57f1228b6790f9a6453646def816"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.1/onenote-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "692ff83356969f24cf22cc7998d8a372fab1b0b54734acbda9fc0b028a49761e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.6.1/onenote-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff37961b0018b69d3d0dd2c9ee344a81689907df1746174c59618c2d3957bce9"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
