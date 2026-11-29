class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.4.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.11/notion-0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "59afa35790a2cc1cbebcf40086368a762355c0ba3f4ddc34b69b2a246d16182e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.11/notion-0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "2634b1205edf09a9557357c901117a51d21e86bd8b331cf3d8ed2d4186c70dcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.11/notion-0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aad6b858dd574ca355fa91fe65bac3eb795caf06f18fbddff690c6e1a404568a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.4.11/notion-0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd781ff3ec0778573ced4bac8f58597e90b5fd5c3fb4dcc649ee22b682e100bd"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
