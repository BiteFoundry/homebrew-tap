class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.0/outlook-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7fce79db40f368fcabbdb4a9609e655d0aefdae49f756b20217a5c18b9d156ee"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.0/outlook-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "6f6f919f87d6b432ebe9b0eb0dc82f34167124cf2759fb23c779bb47b27e5d57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.0/outlook-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c1113b264abec93f52c1eda85d6ee56af97f46396069354a6aea8344c6eaf4d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.4.0/outlook-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6287be5dabc68dc144f1f388a63ead4043f23c3bda983ce6a5eb3dd45672117"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
