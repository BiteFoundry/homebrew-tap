class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.0/linear-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac49ea33fd9b3c1cdbf0e2bc56ebc2405286ecbdafcfe66006c11df42e2e729f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.0/linear-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2a3332ff755620eda57354b161083f19d3368bbb0371587b9cdbd43eaeb8801"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.0/linear-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a7485b40d23f5600b1def138cf7ba66662d19c4cdf1597613701e2d21c82b94"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.1.0/linear-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6d69bc5521d97de9ff42db47cdd802e73627ac107d0169497a6c4a5860a717b"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
