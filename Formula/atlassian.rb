class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.8/atlassian-0.10.8-aarch64-apple-darwin.tar.gz"
      sha256 "4177ea8116833c140e5e84756f29affd20155fe9e0b078f46bdb792dbdb04c0e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.8/atlassian-0.10.8-x86_64-apple-darwin.tar.gz"
      sha256 "48b9374b6c5a20c4d8706a95454700b39ee5d524289d394e35137dbc76b0d96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.8/atlassian-0.10.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95eb8af6e3ccbce83429282f075072ba366930b7c1fc33be6bdaf1e3324fa397"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.8/atlassian-0.10.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2863cf7e2cdc9df6a0182f98769455fd706e681409105a01eaab445684cee81c"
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
