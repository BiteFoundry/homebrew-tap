class Atlassian < Formula
  desc "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/atlassian"
  version "0.11.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.2/atlassian-0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "c08a56ade2e1c52c747e76f24a57c5e2c6471c786f4f00ec8c5222f378a5423c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.2/atlassian-0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "9c794f7502e2ffe3710df009f9d5926f669c4143548aabcdac6ee04ff32447b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.2/atlassian-0.11.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a185fb20686a77a5db88f5d235f185e854cb7df85519ba5945ab395f1225dd81"
    end
    on_intel do
      url "https://github.com/BiteFoundry/atlassian/releases/download/v0.11.2/atlassian-0.11.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "648c33d927bf6567a9ba24613a637071a13fd724539982be08467f5b2505d546"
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
