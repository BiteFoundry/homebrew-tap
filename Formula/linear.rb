class Linear < Formula
  desc "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)"
  homepage "https://bitefoundry.dev/linear"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.0/linear-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f070d26731f2d328610726fda677a8deb41d6557a3c9e8d23cf30992f8b8ad5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.0/linear-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "df8239130bc3005f24a4785da50118085077bb27aa07ad6c30ab8932a5fbba3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.0/linear-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "33eeb2b157aa081b5d86e5a45e702271e1c96bb3c3c8ae9a5179f0b2d7aa4b78"
    end
    on_intel do
      url "https://github.com/BiteFoundry/linear/releases/download/v0.6.0/linear-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1306b589b828dcf198a8f0f5d9463534c9b5acaefb6cb36f533a548f107f9087"
    end
  end

  def install
    bin.install "linear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linear --version")
  end
end
