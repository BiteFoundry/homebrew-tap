class Outlook < Formula
  desc "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 26 MCP tools)"
  homepage "https://bitefoundry.dev/outlook"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.3/outlook-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "fb9b81165617cab23f2175fd11a6211c6252ee11f91dc0d35ae6c084d8456d46"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.3/outlook-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "7277db7d291027dddfdbc433f5a8d7afe14f5e3f6e7e898a33638ed4a3954556"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.3/outlook-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "546ffb7a16795586059154518ed30c087716e17128318b5dccb7683c5748fd83"
    end
    on_intel do
      url "https://github.com/BiteFoundry/outlook/releases/download/v0.9.3/outlook-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e45879684a7f5a87df1c1a276b9a6e6d58c3857ff0c841664f941942a50798c"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
  end
end
