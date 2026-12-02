class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 59 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.1/linear-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5f25f17265d6cb9ed3d49df32e02735c554713705674142428670a589eb9d69d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.1/linear-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "412edb77ab640d2c0e5288c10e20a593d66a79b6d622a145798c7f73caa55d0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.1/linear-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab6fcde93c8f0869b6b9615afddb8137561b3e3f50b0abf09319eb99a6302844"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.4.1/linear-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfc6f4bc01f3020b9695f4c1a32294e6bb419b07d2b6e83a818a245a7d42ce22"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
