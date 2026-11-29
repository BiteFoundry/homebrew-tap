class Onenote < Formula
  desc "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools"
  homepage "https://bitefoundry.dev/onenote"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.1/onenote-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "0b135340a94e8051b31123306cce69355153dc873587635291dc39b81cef15de"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.1/onenote-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "756476d87f667e58c9cfed9e44d6eb1704e4ceacb6b7961a9b3c51f9c1cae9d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.1/onenote-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16ea65f748b0e34882691c666e19643ebf6d61bbcfc84384a24047aa664c0b9a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/onenote/releases/download/v0.5.1/onenote-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f8878277dd470c9e6b235e78cba5b223e08afbd4423f11765cc13b161d12e65"
    end
  end

  def install
    bin.install "onenote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onenote --version")
  end
end
