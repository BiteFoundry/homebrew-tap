class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.2/onenote-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "a44c9a8bb47fbd3c3877a6ae9ec1a26bcae618b8c0923a31f0554eb7cd234303"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.2/onenote-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "e055089ff9b5aa5fd95787a6aeecff85363159d0f406b03a724a3956296ddb70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.2/onenote-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b79e56fd5efe86fc1d4c5636be58beebd961a6c3061127b6061ad99e5c8ead38"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.2/onenote-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d6b189b27e05e553a8177f0b249818a4e9410fc8d20ed35f4f26a997f2cc625"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
