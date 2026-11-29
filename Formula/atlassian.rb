class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.8.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.11/atlassian-0.8.11-aarch64-apple-darwin.tar.gz"
      sha256 "0db6c6ded9b5005e2f000969d22426260d65b2bd81a61afecff616c1f58ff3f6"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.11/atlassian-0.8.11-x86_64-apple-darwin.tar.gz"
      sha256 "4c93255ebfb088c513fe71aafcac32845c4d21581897750b75f2c3e87bc5404a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.11/atlassian-0.8.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f887f8b9b11cf7d3134377c0bf22f2012e4b9381044237ad89d675cc538f118a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.8.11/atlassian-0.8.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38896aeb86396a778d334777a73f4eacf18df8b7765ae0751d75d44b0f3cc315"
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
