class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.2/onenote-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "2c0fcfa303dad30ff58bc3ba432d6cde810304cc75731b99e81e9b4ddc880158"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.2/onenote-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "939d17b24b253fa9cbc2ead0eb08c0c6af64d302910c5b092ae78f39d30e1024"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.2/onenote-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7adfb5ba4c21e71d46146ff6c4b85ea74305a79bc6548e3549ca66de4ef6b923"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.2/onenote-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c14d274e0c72f0cd2c582192f4c824ce4839437094733105cd7d3c677212f0d3"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
