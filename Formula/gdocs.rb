class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.0/gdocs-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "06d0f4c6767268ee9fd45a1fe1c0d3c2ad62d6c00058e574bb15d7e1e5bed425"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.0/gdocs-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1017547d8eb58b01c7387534e9bf413f7bb83177132c2f2ab6d8cc842b27983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.0/gdocs-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc0d7489dab89760eb610d7e0ce3132ef1dcb327658cfb7d815abd70f96f826a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.0/gdocs-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cb068c22cd1af4f4d6ca78e59dadb3f23389e27696f433da14cb5a40d3b0a05"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
