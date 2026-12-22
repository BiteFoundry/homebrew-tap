class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.6/linear-0.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "612c4e20dedade6abbe6d2c551db45bab547535a065a853ee85c6510fc06bc4b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.6/linear-0.6.6-x86_64-apple-darwin.tar.gz"
      sha256 "fff47c53ac5735d5367bddb1c42800fa5e779c47fa4d539ac2ba1259cc3d39d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.6/linear-0.6.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61e56033d29baa45d5ca96731311a876325835ae125082ef01473c7cde589e48"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.6/linear-0.6.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23c38cbf2a547009f402649776ef6bd95f2a0b692b4814fcd750ed37057a03b5"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
