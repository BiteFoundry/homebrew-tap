class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.3/xlsx-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "844ad43ece3b9f0c5dad6bf11d5cb5e1b312deb9e2df4167d158441b53ffd405"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.3/xlsx-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "6e4e70f4350a492e85f744c0b54d7fc57e3f310f3873b275212b095f7daf8b59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.3/xlsx-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8993f664e6b69a5757404393e4744928d4f74a688f47ebdda60f63e85cfe065a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.3/xlsx-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cb7986c34da1029321d6ea1f7abc0d822255603f5db93acbeeb0e363e46eba3"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
