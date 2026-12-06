class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 22 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.1/notion-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "c1e8998e09d0fb31a7f4917154bee41bed6013b6c54b7b83a8c2a5e944ec518c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.1/notion-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "02e6231841f93f7c8a128292b6408174aa0e42ac13f79497c818e54e43fb2983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.1/notion-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06f213cb7f48ce4142b12931b9ff44dff8df27f799c37953caf365dc7b6da32e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.8.1/notion-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68376cfd656f10e3bd3784f6f8c12008e927fbe6b414e1f7cf09c49760792d5b"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
