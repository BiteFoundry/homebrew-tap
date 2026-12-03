class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.8/notion-0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "8851accf5a3bcb4cd44e09913ec62c9654dcb91f4a91e750e2cfc5ea0e3a1489"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.8/notion-0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "69be72b1e3c3ab0e2ddf2d9bc0d02d98fa1a87e184394109d893226dd944a1a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.8/notion-0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7d8288de0981dfa2ca177f94502bbff694625a5a8d2bf1c3398552b606e29d6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.8/notion-0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18ea5a11c5835212553f79eba108544bf42153d5f66cd4060abbad5a6414d2de"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
