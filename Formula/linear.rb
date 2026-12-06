class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.1/linear-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "f4a5f4a4c0af3361ef62af0a341684d9546978673e27309b375937caa9a6d5a3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.1/linear-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "1ce76dd64019ab4b3d0ad8c7e7fa2226104bf947c2bd7174264ea523439fde1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.1/linear-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb3d941878f206d3f717cf86c9d7edc3362b72032507e25cd5add76d4da93d0d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.1/linear-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6adb0ad12044f0b6983e0de0e293815c88990e263f8085ca689a6cf6d70c7613"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
