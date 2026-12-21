class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.4/linear-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "7c850b7cd3714fadd0c9aeedecf3fa2bc43e4803df19a3214a16610e76bd7fd2"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.4/linear-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "6d10f9fbf07ad221bff871e17c86b2ec1d1c6176056fa9541aa9fa82553c682e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.4/linear-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50496e8845f31331bec57edee2e460e54caee4dccf282668b7e09b6e7cef0cce"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.4/linear-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bf060f277ac59b5feeb4a2b67475f90ba01f592d23985f77a7643f7da412904"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
