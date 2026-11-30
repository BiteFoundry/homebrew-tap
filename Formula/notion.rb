class Notion < Formula
  desc "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 20 MCP tools"
  homepage "https://bitefoundry.dev/notion"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.2/notion-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "b2f4be046e53140ca2bad7ce12a1cbb25bbd6d54c3d3072f244b515aed0d9b77"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.2/notion-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "3f8620d7b2e607c7326e8492d339f0d2a2638e89fdcfb750ac3a0d31564083f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.2/notion-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "acb168a1932fcc38b51214cfd87241ea53a04d83ad6e9040877453de8789645f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/notion/releases/download/v0.6.2/notion-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33d39cc4d167d6d33fba01d68e28c4991d75e2348451a2c93f383ce8aed7e15b"
    end
  end

  def install
    bin.install "notion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notion --version")
  end
end
