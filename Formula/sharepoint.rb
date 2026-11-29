class Sharepoint < Formula
  desc "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)"
  homepage "https://bitefoundry.dev/sharepoint"
  version "0.4.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.8/sharepoint-0.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "412290697e4e39f8fa9c015871222095a1cecf2b258ca94bc52f88b91d2f2296"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.8/sharepoint-0.4.8-x86_64-apple-darwin.tar.gz"
      sha256 "c75e3c72fc86f7a6a71c50c0efa50f370a77743fc6dff40b58da71762cd4696a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.8/sharepoint-0.4.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8064b4c9cf498572829cabaa077ea2ccc73aa99237ae3bf74d4318415712cb22"
    end
    on_intel do
      url "https://github.com/BiteFoundry/sharepoint/releases/download/v0.4.8/sharepoint-0.4.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "653af77614db57c6e734bf992ec30998712dc9796a9ab51b58488c28f39a1673"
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
