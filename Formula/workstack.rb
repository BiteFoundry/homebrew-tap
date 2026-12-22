class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.5/bitefoundry-workstack-0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "10ffdfbbd7cfdaeb16e4b882ce67cb26f64313e4e89c4661211539b51ece4b73"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.5/bitefoundry-workstack-0.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "32af3e0c078238eb36fef9e30d425b014776eb82286ad81a9b804b3c0a86d15c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.5/bitefoundry-workstack-0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff68c1bc7a7d656fccdd39361d6fb1a56cbb6953190d6bea796223ec04d2e11b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.5/bitefoundry-workstack-0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0dd5487ffdce921fca6f565dd6affc5aadff2a22b4b724bc87dbd4f16d5975b5"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
