class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.7.0/pptx-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ac020cb3db667e95b484301c0173a064a4bdcaa8743a0017c6ae095067d7b15"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.7.0/pptx-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "ffb7b396ce94029bed876db60ddd6c2a5283a54e02562d314168eb0c298730d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.7.0/pptx-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d413e565c80a37efbf05e9d7a935ce3409a9e39011c3523780ccd0736f83f15"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.7.0/pptx-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9ec5be3795aa8e78a38bc2187f70ad495135ad51569b6af308f75b2c8956c05"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
