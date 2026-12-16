class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.3/linear-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "f49e65fcb239ab31e574abb432abfb15c9ac7f48bcbbde440990d03556ec6a8d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.3/linear-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "84dcf6058977fc5e586c338d47f55140fabda28c213e22581eaf5cc745f5a283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.3/linear-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "180357f2248d40b2fe76d9c01afcc773e77f557963728ead8203480fffe8a0f3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.3/linear-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "323e7b64ecdb6868dbea4af3e1ee1605c7530fc80ac9f5e71c75a36acd3c537e"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
