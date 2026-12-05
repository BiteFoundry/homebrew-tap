class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.2/outlook-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "8ca716539dad34b54fbcf0a061299684e0a93bd344fe98e5b47274bd8bbf3f21"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.2/outlook-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "1d11f50a23304cacacd1da39723c0b1789f6f1cbc47547f659f809c8dae7debb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.2/outlook-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7949823fddc31a99bd4dd2b9c7b3678b53cfbcc8b85cb0da7c0036706173954"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.7.2/outlook-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7035d0ad72ccc21cd0fbf30147b48265436cea8436b177b0107a42fda0fb4ec"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
