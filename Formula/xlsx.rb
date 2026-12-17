class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.0/xlsx-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f431211ecdc89a56db6f8aebbc4592723aed138d5b0c711d94196e32fc3fbfd0"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.0/xlsx-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a49874f9276e47064a60312e38a71957f5c1f0e1fe56621cc65c521356a2ce56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.0/xlsx-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb73c8d6db72f10a2ca9abd0ab3adfa233bc19de7ddeb28c39da9e8623d736cc"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.5.0/xlsx-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39be85c15023b92e184a04ddf9cf83cdd3181056b1bc3979a64ffd6338cc6404"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
