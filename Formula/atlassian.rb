class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.1/atlassian-0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a5cd8b1cf599c167122d3282a17e1e733862d6a1226884c5a8d9570fa758bf7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.1/atlassian-0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "e40bd08efe84411a5d57783d227f6ee1c95f8ffe966269a085232f88b05ea068"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.1/atlassian-0.12.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8459f9bb3364e52b99de1cc4ead9e3aec313f4323717e6dccfcfb13cbce4ed22"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.1/atlassian-0.12.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bde368947ad6351f97f8e4b34038a8912af23c41ffcedefe8e742b4f03f28f66"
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
