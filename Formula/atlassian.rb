class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.2/atlassian-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "94705e706c2b20c24c4e13187a2dcea951173cdaca4c42058242364a5cd2e0db"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.2/atlassian-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "42cd9d6b7836fedc5a8c79f4e8b9f4b93dfdf2723269ffc5e56ad3d3b79c39a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.2/atlassian-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9b4142c50d1d89b7368ad5f7daaebb1db8901236c43d158237d0090bb929e44"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.2/atlassian-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82bf475274f676babffba926ed5d8e8e2ce9927221ffd130be38c0c3293f2b7c"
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
