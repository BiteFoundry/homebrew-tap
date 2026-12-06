class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.1/bitefoundry-workstack-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "6a8ae03db8df8477291c088f02a05be6882de50a9c1dca74ca8f8cfe58fe25ee"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.1/bitefoundry-workstack-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "31a4786a9aecb9c792dd33bc4d65b1a59a1e479c29c6a1588ddeeea72818e2c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.1/bitefoundry-workstack-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "186cfdff6473d07eeed14accd1ead53c272b6bdd6652090435f260eb2c8ed28c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.1/bitefoundry-workstack-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd603defda012582392839b64da5a6b6c17d2bd6855625ecf2421ec28ecc1458"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
