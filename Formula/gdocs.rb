class Gdocs < Formula
  desc "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 11 MCP tools)"
  homepage "https://bitefoundry.dev/gdocs"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.2/gdocs-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "d43da79b61d803775ada9e258e9e9c8ba4cb7502dc63a9704303830c2a33149e"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.2/gdocs-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "2a76c71c05ec7f4c73c809f53af49582038fc61ff94a688068c4ea8f327e23a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.2/gdocs-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aec9f62aaeddad5b1081b74eefa5f167d90fe6a849e188a0a9a53cf5164e5f8f"
    end
    on_intel do
      url "https://github.com/BiteFoundry/google/releases/download/v0.4.2/gdocs-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "604d4552938b1c9a704f4f99db208de07c245afe5fa504cb1c249f1f0e1784fe"
    end
  end

  def install
    bin.install "gdocs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdocs --version")
  end
end
