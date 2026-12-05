class Workstack < Formula
  desc "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools"
  homepage "https://bitefoundry.dev/workstack"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.0/bitefoundry-workstack-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "419b556832d69225f8cf51e604c0e60c8987da6ec5b49b225470a682bdbc47d9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.0/bitefoundry-workstack-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "1dc7e1803c13b150a0002ed7a82b9d49eeeb8c9fe4bcc755e5ec547dcb0fa4d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.0/bitefoundry-workstack-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85f087875496a181ca849992807440c35acd3ded39b2305342fa4ab8c51a8157"
    end
    on_intel do
      url "https://github.com/BiteFoundry/workstack/releases/download/v0.4.0/bitefoundry-workstack-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e108de0522b08058a92dc12b1caefe5bd03073f37706a3ea0afdfb6ba2f8e061"
    end
  end

  def install
    bin.install "bitefoundry-workstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitefoundry-workstack --version")
  end
end
