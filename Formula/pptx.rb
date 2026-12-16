class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.1/pptx-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "3ae47359c617c91315fd2318b9694aed90fa8d18a5a5c867cc8902337e4b3b3c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.1/pptx-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "af3fab60da6b36db8e6a46a7337acce855e0b8ea83089058e3c651062dcb75d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.1/pptx-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bee82dd81e79242e5049793cc06acc40f729efbbd810bfc20e1edc2e1ef1884"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.1/pptx-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5db464bc9dee5a3e89a076c8d193ae698680ccf5c931bdbb4727407d2a430bd"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
