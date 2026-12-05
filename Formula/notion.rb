class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.2/notion-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "6c59109e8f800205f7ca16458a3df4376452b62918c80079b1704745104e155e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.2/notion-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "4f645b44b35cb9f18eb88fee02a425771e2f064bf5fbd31d007751291afdbe56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.2/notion-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bf5c393148a0ca30b3057142c28cc3bc188ad89c653e1f35941fc2f3005ee05"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.7.2/notion-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b50afe569f15a568a3736e7f3e6500925fdc8f6233692110f125587aa7b6b32b"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
