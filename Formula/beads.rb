# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/beads-0.4.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "47939f15d9131175d3aa74df3a3c97b73dbe91c303aeacedb26cbacc6e7c143b"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/beads-0.4.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5b2b785de3764a4dbf84cf5613e62565d5007395703e7a4f91562e9c7e2ae613"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/beads-0.4.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "b27c7a7193dacdaee144ae423b8f44d519433b2743183272ffe37521bc8244db"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/beads-0.4.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "8b50fc2569f55a4f28012039feb7a93e813c1f23a9a2d005c1a0c2bf33cc5dd1"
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
