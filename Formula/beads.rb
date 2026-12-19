# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/beads-0.3.2-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "ea7d8a3123d059c7177d73b15ba06d13d5d82a877d4ce5fba971af9456234a27"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/beads-0.3.2-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f3a75ccc8921c45668e74d2a638b6a4aa8e7c1d2e034cc7022c1a8494cb59410"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/beads-0.3.2-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "e07331b0e61b2719fb01aaa0d3b20d05b3eecffec2c09404e2af0ef1b4c59c16"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/beads-0.3.2-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "ea5be75c3afa3d4a7c705083a7f3bf406a550e360c36ec5aa34dffa0f6252c3a"
    end
  end

  def install
    bin.install "bd"
    generate_completions_from_executable(bin/"bd", "completion")
  end

  def caveats
    <<~EOS
      Run once per host to initialize ~/.config/beads/config.toml:
        bd setup

      Inside a Git repository:
        bd init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bd --version")
  end
end
