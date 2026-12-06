class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 26 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.0/outlook-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "90ec52b48363b2a008638c7c81f963f2ac390ed949ebc1c85b9b6e5f8f59baf9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.0/outlook-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "93ac8009e939a7ec5b4987a8edf1c9305d0b6e3f445e26e14904e25ddc3da4d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.0/outlook-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f789b64d6dc7950e66f69cf8ad7a0bcee9e22621abdf1e816ed90da8cc260d3"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.0/outlook-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7f5b0d154bb7ec588b88c1104d925bbe21eb69042b82af10d34f9d6a20476e5"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
