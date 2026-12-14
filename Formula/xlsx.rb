class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 4 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.2.0/xlsx-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "46bd545d6bfa2861c941dbbc5bab897c89e5f610a445f59a151f2e3d0073ec5b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.2.0/xlsx-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "bb57b52de5d0c7ab5e1bbdb69d13113bcd0fad961ac72448df9dc9cf1dd3ee7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.2.0/xlsx-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32386384e653d3c00c4781e21d229e7efd017ecea01c0b60f9c2c50e3e1f42e4"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.2.0/xlsx-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f99924cb4b2268217e9e117d0a8de63af318967cc725ce011285818db636b480"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
