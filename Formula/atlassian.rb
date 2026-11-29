class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.1/atlassian-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "55fa6528b556ae0134c3100993bc8aa1a3dcb5b375285534e11ef762faf12e9a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.1/atlassian-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "51af42858f4f2494c1df3fd251f72f060d853de538a837312ce0f01db9c57f07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.1/atlassian-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e18e270579336e18918567f5585a244ac6a34c52e77aedcc461a60f60a597aa1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.1/atlassian-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d3626bb2accc37a996bb9bf3aecc3321300f1d6ceaf6cc082a59e0b3b6f4f3d"
    end
  end

  def install
    bin.install "atlassian"
    bin.install_symlink "atlassian" => "confluence"
    bin.install_symlink "atlassian" => "conf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlassian --version")
  end
end
