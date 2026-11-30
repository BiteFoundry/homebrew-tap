class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.0/gdocs-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec473eae5e11d93beb919e90d5bd3c636ae96e2d6789fa814a36c03ab91e05da"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.0/gdocs-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b0deef2268619a0e64451a34601a9309a14edb540e85795e16539aa6e312397d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.0/gdocs-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "769d080d51ae2f7f7ae88d30e3c5e528e44329872d9cbb0e9d914ee764c4a467"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.0/gdocs-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaa55e7313d13d94395dc7228f356f3ff67b120c229ad8aaf0b15dd4b028708a"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
