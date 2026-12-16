class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.1/xlsx-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a5406159944afd0a19852cb3764ca079d2696faf131d5c612e69d771c35ef54"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.1/xlsx-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "4d49b1d8cd0e73f19a4eae2b574cea7affbd800e0a3a704ae49281d208407606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.1/xlsx-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "719f7fbfff2e5821e32fac0436b2f2371c0eaeeddc590d69fbd8160486d79c96"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.1/xlsx-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a48b7c26895da40ef26f51c715438119f01bcb9826894f34353644b5669ea77a"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
