class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 59 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.0/linear-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "9edfb5551339c75a565e656045a2c4e7a0236c4736da6919e4a1dff7528b2468"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.0/linear-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca3177c97e23d8aa60ffa96445becd248762ed2c4c6d0ac378893854e12bc1d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.0/linear-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0329b6ab7725b856e58da18c6b039f9d7e4c99e565e497c22243834dfae78225"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.0/linear-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17c048e7b26523fe7c06009ed8bc428d43be3ac5520e2ff9df54bfc5fb066393"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
