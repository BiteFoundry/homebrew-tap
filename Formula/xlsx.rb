class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.2/xlsx-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "d4e85770f55106c1610425fe0cac624799fc053067ad4817817aae2ab00305e1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.2/xlsx-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "5f28e5c0d5b764befe56524f283ac8dc42e679c413d547fce2424327787492c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.2/xlsx-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b670b376f7ffe7d88866336e93f0857c46f4a9d033a4484c3a091ca83ceef359"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.2/xlsx-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a4718c5331b69bd1c38eebd97cded3b2f9c8be3d9db77e39e92e55e4e31f126"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
