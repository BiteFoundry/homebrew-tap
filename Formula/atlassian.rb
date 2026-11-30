class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.2/atlassian-0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "6e5ea3a60ab608371bfe94f6982a18ffc5bf84b3d034efff19c580d21fb66b34"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.2/atlassian-0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "5e38fef2d3eb8512a13c03fce59c8bc57f962194353f0a40c26199b150f8ed48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.2/atlassian-0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa59d90d1e73d6e849757d0c2efc1b9425811986b9022a70bdef151f7a430173"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.2/atlassian-0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c1688644efc81318c8f6822e43592d13aaf5dc295028f62d4cd639f341071d0"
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
