class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.2/sharepoint-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "1315ecd985250ea28841231df0e522f1b880b35d15bcf18f4cb437bee8f1d857"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.2/sharepoint-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "8436b5be3cf9e9bccd0f551ef111d4f357b3529dafe8e815c5c1fb11207454b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.2/sharepoint-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc60c576a96da4fcfa96254453f1ffb8ed63f659a0e4a7f36c2422c0ce111db1"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.5.2/sharepoint-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c6ed326621fa01e734a027983263b710f0569ecf3bd182b6e018cf6b9c922db"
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
