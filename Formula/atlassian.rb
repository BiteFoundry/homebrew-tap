class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.4/atlassian-0.10.4-aarch64-apple-darwin.tar.gz"
      sha256 "764405893559f5ee2afe0c0412575ca6da3418a9f1661889e36e5fd436d7ff13"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.4/atlassian-0.10.4-x86_64-apple-darwin.tar.gz"
      sha256 "a15975334ffd5151b557e0cdbffb17453e6f5d7756130eacae4f88a65afedda5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.4/atlassian-0.10.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7879003373c0c011ec1d86bffc82aa6e4517fb253d4c6cf05d8697a731d8c10"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.4/atlassian-0.10.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c62fb7ec4eb33fc1b25acf41a1e4a02ec2d65ecd2185739ea6096716dbd61aa"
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
