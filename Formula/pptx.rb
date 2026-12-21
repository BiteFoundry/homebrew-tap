class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.3/pptx-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "8c5ef5399aa3a307d444714773fa6bb4365fbaa63eac5bcb43f128bc6fc30e23"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.3/pptx-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "34213465a1bfc78112ab745424beb219c53eca7d0ec4251be5ec3dd086687dab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.3/pptx-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f24a4dad64df59fc9ebd463a8ea3ea847b5eeb39bf3edb0e87f4c3f0e90e60d4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.3/pptx-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6017b13cb997cd6b79418ea5d7a732f9b78a8415141cc235f1c57c8fc8c7be39"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
