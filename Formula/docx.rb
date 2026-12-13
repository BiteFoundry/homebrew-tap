class Docx < Formula
  desc "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)"
  homepage "https://bitefoundry.dev/docx"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.16.1/docx-0.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "093bbc147f9afb1f800ef48c649665268af643558b8cf9e437b55914af9fe715"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.16.1/docx-0.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "bc5edb1f45347230deb1e89e2156bba0f4bc804461fd8dd098eeca6d91a42f5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.16.1/docx-0.16.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20dc2956a14625674a6d4699c92c2c57145e0ba1098077d49305efb4380a1a0a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/docx/releases/download/v0.16.1/docx-0.16.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61a5bb6e0f1e85d7f269b7a681e7b246c8bde4cfce3405e1626729eaa2db7ee3"
    end
  end

  def install
    bin.install "docx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docx --version")
  end
end
