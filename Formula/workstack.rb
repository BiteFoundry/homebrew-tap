class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.4/bitefoundry-workstack-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "3a820025a81e86b3fc9baafa4e805cfb2005159a45a1e9a744c286c8302c3bb9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.4/bitefoundry-workstack-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "f6a2eddf6238a371356b7839d43d7c738543a7deff9f92b296dbc690184cccda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.4/bitefoundry-workstack-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c72f49b9c4cffe59c799636d4e29d7d0cc65fd09f093730fa87437a3f745d5d4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.4/bitefoundry-workstack-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f59abc4ba1691a71167d727e11ce7258110047ec659286d246f0d0422a452631"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
