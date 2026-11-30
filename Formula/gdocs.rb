class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.1/gdocs-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "66e111cadc90995ab12e08ad076516d8f476f05a83a15cc9842ba5bdd1d10a69"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.1/gdocs-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "43c40cfcfda9881f1d137fc106e37f4e950d549748186304b89255a8daa7960f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.1/gdocs-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbfe6db23748508e5fb8c88e205da1d4f38a976953d2bdf0e0f760719a2c6df2"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.1/gdocs-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3206fce03e21d0c43a4485370332e7556f79a1f56ee4e91557487564145600ce"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
