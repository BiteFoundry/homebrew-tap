class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.0/gdocs-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e7929c0de9e04957a53075393a224f4879f0eb65f323b76b789ef8ce3241ee5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.0/gdocs-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2673df53bbcf397100f42294dc435702fc2061a460dde1795897baf91d133d46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.0/gdocs-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e45852a5548d34f34c6172121780f66ef5adaec298918e1d80da35140512a58a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.3.0/gdocs-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa2f184758fa0c455e424b28e00eae66f1472bccfef9b60dbb05b3ab2c41e117"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
