class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.6.0/xlsx-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "474b6515fe05098546cbd5bbe213c772ff7136e411b32c93b0c9fc2db717ca3b"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.6.0/xlsx-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "4f259daa2315122355c30d004c728268ea749942176320223f7987870d30f75a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.6.0/xlsx-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d72d3bfe50cf6903d722a53cff3392661eae12419a7b8f3a767738515ee3fdf"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.6.0/xlsx-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e238f439893ad82befadb5b421a905829f6a881090db6d56e0fd37532b31202"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
