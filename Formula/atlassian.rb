class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.3/atlassian-0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "0cf50ab1addec84889ac956c015f0dab949f06494d0758ab3db280a358d221ec"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.3/atlassian-0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "c434fa8e4a9d488e20eae65b984acb47fd986d40cc631ccf24eb175fa5ff5217"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.3/atlassian-0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ad450222415571d077d06796c558ebfa2900f7bd484cf8f26b03464c230abb1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.3/atlassian-0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "936dbca7c0a69a68b20b720a00a5395d1eea18fd6ae5005efd852a39613a564e"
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
