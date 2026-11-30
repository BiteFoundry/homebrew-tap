class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.0/atlassian-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "51bc44f73abbe102eeffc5737b552bb2d6f54abc9d899775da902489665484b1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.0/atlassian-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "907b971347c422107cf8c596b4042826336d70a1f88388263766dacb266d16b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.0/atlassian-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2476fbc2698b1e28d1d40292fbb1cf902580b3824764c75d2b2aff74a07ad11"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.0/atlassian-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cf55a6051b73d0a389c83ad7bd87380d4f916b5aed0e32e630542e06ef71fc6"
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
