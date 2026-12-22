class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.7/linear-0.6.7-aarch64-apple-darwin.tar.gz"
      sha256 "ed3ffc12e6384efba22fecadeb8e29680e5a99e7678133b8dae6a504ff8de79a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.7/linear-0.6.7-x86_64-apple-darwin.tar.gz"
      sha256 "9dd845926dd13592fb08cf14d8867e1204fbc51aaa6acb67a43b51949ebff04e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.7/linear-0.6.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5709892fb68b0e5724f9b4b1a1e581e9c4036d59ceef7f6dea81ad64a9b7c350"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.7/linear-0.6.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "108ebf4546520cb39dc10e59c3a5262bad93f5aea08b559dc9c34ac11e8b62a0"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
