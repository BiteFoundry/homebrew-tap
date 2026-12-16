class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.2/xlsx-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "f11687caa9793cc402500bb26ff9dddad92e40fe57a047d521674019e8504bda"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.2/xlsx-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "854d6b6bc7a1f9923bb066d430b8ecb3aa629c94928e79da07f4111fd495ba8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.2/xlsx-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "640d37aed3da80653def0d8b4ca3d17a36d262ec587f341ab72c0de901dd0025"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.2/xlsx-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "766e0097f9a0a6ee4512c7a7f099f7caee99a02aa7d52aeeaaea25a8853b6343"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
