class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.3/atlassian-0.12.3-aarch64-apple-darwin.tar.gz"
      sha256 "04a122d543590fed93be3a88edc24efeac690abd45c726d0f29e031826a68de7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.3/atlassian-0.12.3-x86_64-apple-darwin.tar.gz"
      sha256 "8787c119dd629b3f1e7aa799ad2c244c3e64bbe4aee5042b4a6b1b942508e3b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.3/atlassian-0.12.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7e2ca734e98ec7eb5e78f710b9ba7af97abbf0770c3c46ee4b1feca14428f5b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.12.3/atlassian-0.12.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dc02ba9134d0014b1441b20ad6fd402beed751f0fa09b565f9086c0bf5548c6"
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
