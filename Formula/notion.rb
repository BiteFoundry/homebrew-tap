class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.4/notion-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "1205137892ee732a0831507f79a4c132c79c557c221e3fda4f0d7778550de4d5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.4/notion-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "32667a95b494cb0a55172b848f60947078fd256f88bb36fddd78fe3eca284ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.4/notion-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "571f8afd434ff710ad1ffe2f70ca411804e9dcce0119df593c6bbd0f236ab003"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.4/notion-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e29d27f5b2acc28c0d4906ecd9773a51fe009ddb7d2c2e75681cfe73413a3172"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
