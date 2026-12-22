class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 11 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.3/gdocs-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "cde2f064f0c91ec764dcc7031170df6d967780380afb38f042b796d833f25c4d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.3/gdocs-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "733cb7975855db64b0dd8ab8403554504bbb6bd4f222b4ac653715fc564a2bf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.3/gdocs-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbab4aa103356690c6d618c0d685bc3702f1876e692828da8694d90a1369bd88"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.3/gdocs-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65407ec1b55ca382eec6737fc8b570e03af0bd89eb0746b62b7d06cda7d60d6b"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
