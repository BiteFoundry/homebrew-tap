class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.3/onenote-0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "0e932711e6d5674f13ae51278927c3531ec3828bc6665cf5032debebfe391bb9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.3/onenote-0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "24c1b8f3c4a16bceab29bf8f240a9f850d2b8f9bf00159b8388f751fbed1f570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.3/onenote-0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87c7c909659e820de34f5caee7b44af6a0c65f87833e9974cb9f337cbae7fe81"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.7.3/onenote-0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b240759308d7371fb34905251147ec406d6ea95a5c86781a2517a345552091f7"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
