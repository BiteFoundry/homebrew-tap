class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.6/gdocs-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "3d9107691a9b2611f4553924fb95bf36615840476ebc4b8bcbd6da30f379b44c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.6/gdocs-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "ae32d676a5f1362cce1ce714feab233a6c33dcfb241c3a74131a5db8410135b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.6/gdocs-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c0e552e1cc3ab1339c23be9edbeaba776ba8f2b2e5de181909bb91826e3da2e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.1.6/gdocs-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "833188bee0104269c1ddae8a36deb331c4685da89fd1cae73f492988e7f29dfc"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
