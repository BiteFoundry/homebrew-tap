class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.3/bitefoundry-workstack-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "96e086526736d241f5529e7881ffc3b8943c87fbf69124f8bb033aeede62aaf7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.3/bitefoundry-workstack-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "2c826dbf40aa987f8a419f2f773140d52896a95fa640a25a19877d1b7364a7ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.3/bitefoundry-workstack-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "221986677c1d975c10e80e8795509f538955879393a6bc18734dd3c45e92fcd9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.3/bitefoundry-workstack-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25b633d96e7a84a151d591d9281360404edd22212051bb5a307467969a32126a"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
