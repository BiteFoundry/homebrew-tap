class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.1/linear-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f97f82d7d1f1421fc63c5bf2e1e8a31d93ec763b4aaff562d68facddf094626f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.1/linear-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "1fa1532215fb52e223fdd9d132a0038e57cb6d176eaaccef740ecf859a25e43c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.1/linear-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c46c1ad6e0aa2039bcd7396eda6b1cb42e0e6a11afbb8574aa77ede10c19205f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.1/linear-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dddf6ba1ff582fc8fc6b159809683036048aceb9599bdc9c3ed084e716774f34"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
