class Pptx < Formula
  desc "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)"
  homepage "https://bitefoundry.dev/pptx"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.5/pptx-0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "305c7831a7d80c6321050a875bf0c6fda6292ceb080d91a52526593170ad00dd"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.5/pptx-0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "5fecae85920b036fe5a0845b4c8c21ed4b6b2b9b39a64c1d0aeca53b5328a4ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.5/pptx-0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15f2ecd31bb5dc3e0656fbd5254810be9b6bba86b2cf6264844cb6e76d33d351"
    end
    on_intel do
      url "https://github.com/BiteFoundry/pptx/releases/download/v0.6.5/pptx-0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84747290c66065deda2b465fe9089208f0bfa3fa141fb25077f6f1903888e1c1"
    end
  end

  def install
    bin.install "pptx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptx --version")
  end
end
