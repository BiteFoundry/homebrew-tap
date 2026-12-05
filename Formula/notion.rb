class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.0/notion-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4b0b744878d62c4d5eb1430862daadf4d8a7dde6a5b2a425fd0c158b0e888e3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.0/notion-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "b80f4c1c9aa0dadc9c599ad446f5157e198b534ce3748f72c5996b4ddfcf7bf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.0/notion-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1e6f071781ebe093e64391416770cbd8de1f95de20afc1eca8b78ef45e5be72"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.0/notion-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03726e358ad9f446844b2ad04ba69a6fa9eb99b9beddc22d4422f19a25a32d23"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
