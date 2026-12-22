class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.3/onenote-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "4bc5fc9efc2e9ef5037d21c16f8791aa721ccecc47a1ca026d7f7c1136619fd7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.3/onenote-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "645a96595d118d00a0141626aaca59eeb3e5b49a44ceb7313c0e4d2d6b9af5bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.3/onenote-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0271f2fcca3088fb4b5e512dbc059ccf53c388b733a818ff34ed039113caa4e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.8.3/onenote-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1c1c45c9d03a25095fae78294c34de1763e0caa73710fa1c12b6103a0c7e03a"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
