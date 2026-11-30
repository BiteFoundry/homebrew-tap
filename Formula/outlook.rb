class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.0/outlook-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "74e864678ac328f95e6d559dee951ae74e13d778994b037e0e741a088303111a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.0/outlook-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf9e4cb1722ae5a6daa1fc8fea78dc811bad649fc3c6c62c47a0a37f18d1b2ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.0/outlook-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4e30a9a88baed59e1b93e6cd5c3a88a64ac014e532560497806c42bae7838cc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.0/outlook-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f09e2091d8353af463fc3d781ad44e7422eb8d94a503c17a940154cfee67f590"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
