class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.8.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.10/atlassian-0.8.10-aarch64-apple-darwin.tar.gz"
      sha256 "e588c4033a6f60909082df00232b732c6373cba589f0d153a6eebccc49a5f074"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.10/atlassian-0.8.10-x86_64-apple-darwin.tar.gz"
      sha256 "c217a702ce0d76d82a064a18009fabba02bbb891283a29cfd37b54b91abd660f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.10/atlassian-0.8.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b114a0a36d6c16dcb7ae2b50a042ea2731628aa7e740560f3d81f28155b4789f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.10/atlassian-0.8.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73ec0c96c295f812a45bcb5bf6e852f637a2f337126a6b2c99da5b29fe0a5c39"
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
