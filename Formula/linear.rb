class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 49 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.3.0/linear-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a779f1a75ab5baf0cdef8cef6ab69a8bd6f7664e0d62c375c1e791f6576943c4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.3.0/linear-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "757d30df22df5e11e55db6a949c81423400554331861df3b29633d01e88dc3e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.3.0/linear-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3cb8dc4cc4b4e6c45dc4ca1a06f65d9cce0c793148a67e44ba0b2d612c64460"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.3.0/linear-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1b7e90a96cf002217a82d69bfee82873e2a8b2fe0e000d6d155de0dc11e2db9"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
