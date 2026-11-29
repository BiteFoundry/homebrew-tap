class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.0/atlassian-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "09aad420ec2ed9c9cfa72aa94b87b7a90cd99225f8a90fdb279f23dcfd1f08fc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.0/atlassian-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd36d6cd9c5ae953122187d61a52cfb5a1bd07b2c2c4515f0bdf582ede18387a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.0/atlassian-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00515283ea0453dea9932f66ef3b5ed9d8a052adaec71640c475df8bc4af4cdc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.9.0/atlassian-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bacd4c204dd3475d7daf2e6044734b296f3a54cbfceaa2092bfd407d326e7be"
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
