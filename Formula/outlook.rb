class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 24 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.4/outlook-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "c6be4b135a03ed738626fc998bff1826373d3a9d5440b37701068e0c4fdde40c"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.4/outlook-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "6ded0aa4fbac3f534fd79b2863d617ced8f6f858bfad9b04bd5c923195fcc171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.4/outlook-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b69698e86b8e305bfb2cba52763e83ff67c17eaa7f596f503c918047e5223f7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.5.4/outlook-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33e07d65fd811213ed6383fd3f65081d45e9547e51786fba48d57bfb73376786"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
