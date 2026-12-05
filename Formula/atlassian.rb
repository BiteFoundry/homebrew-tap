class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.0/atlassian-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "384c460e555196a073b58da37bd1035d6b1194c2757847ecebea35186250b444"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.0/atlassian-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "05d1ec27518f8c8517af5c65b1a382771699492fde809de054979caa4a324bbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.0/atlassian-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13bb13a5890e0dbde8272fb624ea0417603124ec6ffe3ec8b3fff7827eeedb09"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.0/atlassian-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e6b88492d54885d6585782295ecdde405d2a9700491f59c4e2c2d46d48f6a66"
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
