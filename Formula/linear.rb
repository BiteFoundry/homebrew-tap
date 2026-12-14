class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.2/linear-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "9e33fdef524189f07c00ac4ec0e81dcbfbce7783f0ed99b0f44114737e8618f3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.2/linear-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "9b07ec2d8f7365d5a0c6f0fcf1923ee93c17a7a5b2b74f404c0bf450878f236a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.2/linear-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53e5a5b931a2f9092671ca204f91cf41dede902272f9306a9f45b7b63d47e670"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.2/linear-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65ee20e3eb995b80e2b4e3057b845644a36037c05a427a02a3a2918062065ea0"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
