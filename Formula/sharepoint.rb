class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.0/sharepoint-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1c6c30477e72c38782192102c12e199170536f37836de470058bf61a9f6a3b5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.0/sharepoint-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "de4fdf7c2b48ebe2d294d5c15f4c10e6ea8187c05a67400ee2eaeccdce7eb78d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.0/sharepoint-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fe5bff4704e105757a25938e5228a82a611656249def3a8c0432cd7580f0fc7"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.7.0/sharepoint-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e804d5a1dd49189c77f073fb9d782a4c6cbeee96a12e0eaf68677a4cb3a0f663"
    end
  end

  def install
    bin.install "sharepoint"
    bin.install "bitefoundry-onedrive" if File.exist?("bitefoundry-onedrive")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharepoint --version")
  end
end
