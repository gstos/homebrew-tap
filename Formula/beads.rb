# typed: false
# frozen_string_literal: true

require_relative "../lib/beads_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim, Dolt-free, Git-native issue tracker and dependency DAG"
  homepage "https://github.com/gstos/beads"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beads/releases/download/v0.1.0/beads-0.1.0-darwin-arm64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "709944cbef5fe237d6a8ff742e4bcb0b4017dbb169b7338adf8d11ccf03f3b6f"
    end

    on_intel do
      url "https://github.com/gstos/beads/releases/download/v0.1.0/beads-0.1.0-darwin-amd64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "73b4d40b85131ff829ea1d1a5c68e399ec06b4514b517ccc0b2bc3c768d9e33c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/beads/releases/download/v0.1.0/beads-0.1.0-linux-arm64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "882fd3eaa90e97f4a8fcd2bb13f02192c9547c7da027ba0b64da1c1ae1ac9ccc"
    end

    on_intel do
      url "https://github.com/gstos/beads/releases/download/v0.1.0/beads-0.1.0-linux-amd64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "ea7b7366f0666f2356014167ae7c1b81bd4616e4d3889fac27b65676c391c14b"
    end
  end

  def install
    bin.install "bd"
    generate_completions_from_executable(bin/"bd", "completion")
  end

  def caveats
    <<~EOS
      Initialize beads in any Git repository (zero working-tree files, zero Dolt):
        bd init
        bd doctor --fix

      Transitioning from an existing Dolt .beads/ project:
        bd import --from-dolt --export-memories /tmp/memories.jsonl
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bd --version")
  end
end
