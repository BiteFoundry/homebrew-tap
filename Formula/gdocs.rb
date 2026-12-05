class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.2/gdocs-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "85df0c2a110e5c03405e33ff177b3c1ba009bc80bb1eb2d6f328d45eb19ca9a9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.2/gdocs-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "de380de790b4ed8a1cbe1c028180605fc8afaa0d5819c9ae61b9f622ddb2742b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.2/gdocs-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78efc31f4ac1efcccd90858ddc691ad4e4b778cba83f7b543662db59c42d8f53"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.2/gdocs-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07d325b0fe027d86b5dc2d349482a31971ba26355285d2515736e296a90dbbd7"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
