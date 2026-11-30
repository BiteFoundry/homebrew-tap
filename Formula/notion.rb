class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.0/notion-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "9131ffb3aaa9082992f0e30e229946a049a051de90942b5b5978a256d0b39497"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.0/notion-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "34157f61e4677cba5e46f5a709139a560513f296f3dc8519848c1359cb712711"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.0/notion-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "860aab62643de9d9ff81b4c49b0b6b41c667771e7a4c07f79430f5f78d35d0bc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.0/notion-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4625f06cc4bbe4ddcaeaecfebb9011caa12478716af3d26fe9e6d395daa24781"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
