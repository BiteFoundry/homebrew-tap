class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 22 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.2/notion-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "e5300d086f63a487fe870e6beb3bf27bb027d0e4b32981d1fb71d3f9db43562b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.2/notion-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "ba3c063488bb00852a2c42545741f8569dd5e13aaa4d8059897caa86266900bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.2/notion-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "738c98374541507a435e3f7336276825029c191ed97a44cb6089f8421cf99839"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.2/notion-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1722652e18de25b437b946d1c22bc7c30ea2d971c574d3c8e6dc67d59d76f10d"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
