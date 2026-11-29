class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.0/notion-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f706305ecdaa01f1203f42b5ad56d41b355d76a28c1f6db3cae02fdccb977ac6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.0/notion-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec1163a61b11886a0b8541742e652b219e8d156b0b849952174db5fbb89dcf74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.0/notion-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1aa57822adf954087e2c9c4002551f9f96393356a6c7a74152c5bfdfd528f01b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.0/notion-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae5ee014312f74e39c21b7f2b57b9f907519f86c07d8fddc3cc7b1315155fae1"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
