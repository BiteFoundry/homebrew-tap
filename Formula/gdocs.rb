class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 11 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.1/gdocs-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "d167a644984ef3b91f548d82cc6a6516bb8eab25ebabd944e829f8b303116a6f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.1/gdocs-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "347f177440c2f162f98d29b503804053e241131ebb6936540b24ad02bd7ac8c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.1/gdocs-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3903c402b83daaba25822248293d7e097f43e9c107633ad10586f62130944c90"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.1/gdocs-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23931077b4d9e3bab2202050f239729e69024dc8c46968bb42787ace22401c25"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
