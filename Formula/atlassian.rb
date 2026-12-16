class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.2/atlassian-0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "f96ed69521868d190fa1925b49b34e18b226a603d69af1d99928cb897e2c86aa"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.2/atlassian-0.12.2-x86_64-apple-darwin.tar.gz"
      sha256 "d5df8214739371456bea7f736b69ae9010ff3b19eae1132a91d3f8bc4ece5dd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.2/atlassian-0.12.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29b9576fe6c55e27be88701c089d769967f6ccfb8a6c3f2613b58ff4abeb5e7d"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.2/atlassian-0.12.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "712bde75245c905adc0121a031427842a1c2339e4cab51159f3e1151125aa6b9"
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
