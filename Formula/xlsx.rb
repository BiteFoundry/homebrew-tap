class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 4 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.1.1/xlsx-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "ddc4fe5ab4bdca69d380ae0ec99cabd285a626bdc54fd3ccebe661539d03e1b8"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.1.1/xlsx-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "0835fc633f51312fc5d9c620693576710c4002e1ed90434a028120838b5fae75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.1.1/xlsx-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be00cb5a13e4657f4024fe0b84f8417cf5236faf07103b863af5eb02ed422738"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.1.1/xlsx-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41598c525b478af83cfd27ab3d042f5d73056ecdade2eacb8158d43f77724aab"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
