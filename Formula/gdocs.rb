class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 10 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.4/gdocs-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "5c8cc8c0d4e55535c35161975c0584701e08540ec6a2cdffa802e6ec68becbf5"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.4/gdocs-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "837fb2f09bbb4a6bddd8c4699e96391d4750732f4b4301692d30ddd7dc27c565"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.4/gdocs-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bacd36d31be14c898fa195fe0f1fcf4358aa0d326ebc144e9990f2e201807ac9"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.2.4/gdocs-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39975095f0de0b762b4435e40a8ce0495e306caf5ec6694a44640a780419e0b7"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
