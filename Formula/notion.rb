class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.1/notion-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "f8a30288a3605f0e637a18ac531435f2137414c77299356529c70ef2c3d1abd3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.1/notion-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "5ea3130835a72b8dafac6c6822720657f4a20c2733c0df6de32e69da0406b515"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.1/notion-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fe56df325f3df0b0f8ea6e7db6a68cfa2a814282b4d0bf69afd19b27068aabd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.5.1/notion-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "beedc56fc22fa59691003caabe53d43f9047fa55c3446dee9230283adcd92dbf"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
