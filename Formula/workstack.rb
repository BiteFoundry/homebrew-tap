class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.2/bitefoundry-workstack-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "649403929b18a743caa9afb5308e6bd9e150b6e8b7dcf81bc34dedd94eac2778"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.2/bitefoundry-workstack-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "bfcbe56594c0ab2bbaadaa274837df5d64f55bd8e4124a4f5161b8e28ea7ff34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.2/bitefoundry-workstack-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ca519e6bdaecfab2342f87b0d2382adfa6c2c6fdbc720b1085dc8228ac04771"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.2/bitefoundry-workstack-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3be4171cf4de5b8ada95502b6d199d326e24563fc4c9b8478764506ba019a4e8"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
