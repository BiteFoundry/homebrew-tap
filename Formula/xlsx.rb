class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.4/xlsx-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "543f0fb0120ae069fd0696e1d278f0039437d325eb40bdb02d07926c14d4bc33"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.4/xlsx-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "09e47c251049f15d7e2eca9f7487bc55a914733827f3ead364ebb83a04921b67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.4/xlsx-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25c77e70c676c19b4e9b64b64fc24f78d59f46349f3f5f01c8f063858fcd9c23"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.4/xlsx-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85a70b3a8fc473d4be13b9a079e028be5f22dea8fd62b38b74413d166cb88e66"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
