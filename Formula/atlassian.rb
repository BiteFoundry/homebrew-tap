class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.1/atlassian-0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "a7758bec4d6f4cf156531e737a371abbb1f0b3faf8b10595622e5ff6c53151fd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.1/atlassian-0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "82ae556cbefc4acc5a72927bb0b1fa9ee018e5568e261c9a5eadd5b9ea7d7de8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.1/atlassian-0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6630c9a59600f33c13c2d079775c955f0ef7cb4e8b076a933d51bb0d763c1cf8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.10.1/atlassian-0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10c963e4247b9a170624a0ece6731773df7e910f6c66447043f6a22fdd4feaa2"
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
