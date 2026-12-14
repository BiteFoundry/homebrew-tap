class Xlsx < Formula
  desc "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 4 MCP tools)"
  homepage "https://bitefoundry.dev/xlsx"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.0/xlsx-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ed95855b1bb6cb3f0b680244cdfc1d80172394233cc04feb9cb46656499c690a"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.0/xlsx-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3b9eca360a4a231c999ec87657abcf4373561e95e017c8397d8d2f004d79a3ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.0/xlsx-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba1fa9f10445b029b90d5a0b026497a2220f4a1ad0a59ec337e9da98eaa09592"
    end
    on_intel do
      url "https://github.com/BiteFoundry/xlsx/releases/download/v0.4.0/xlsx-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8962ac7349b64e8929447a3de3bc5d15ed01cad61266f12ee97838ce34635294"
    end
  end

  def install
    bin.install "xlsx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xlsx --version")
  end
end
