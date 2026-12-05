class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.0/atlassian-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "a9e2b3f60bf27039234e3d4c6e793ef73e959ba54cdd9285dd3de8458fa3012b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.0/atlassian-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "6ae2fee8b48e46e80983b98bc4c21ab41487dd14788e58f812606ee7c9dd8926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.0/atlassian-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b78bb6fe95b66c90ada1b7c940c98e0d5c6fde5a749b1fdba01a62fd6c9d226a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.0/atlassian-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7c9d6c18e6ffa1d096005d26061d570fee0cf7497125fc7986c5e94a467c21c"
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
