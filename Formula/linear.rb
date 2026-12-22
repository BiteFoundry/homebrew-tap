class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.5/linear-0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "bceaf2acbe90edee3bb7c7674134e5931b184d23b6c8ba83649416bdb613c22a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.5/linear-0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "c9e3a433bccbc5c9c97b0a913a337db74242b20e9261573c5401917802df002e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.5/linear-0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "856f1ea5d7311477ec1a547e3c2b381fb9e849af5ece6a88d4b76e7ee018b358"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.5/linear-0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbb76af09cef703486e7f824f87390edb92efa007e461f00440dfd9b1b5a6b7c"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
