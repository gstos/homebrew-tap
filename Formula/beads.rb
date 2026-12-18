# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/beads-0.3.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "ce0aa82124c61938a96874ccabda8bd4239501e1eaf4fac3811b2596d42e8bf0"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/beads-0.3.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "742180223f759b452dd6ffa64d95f0d9bd0f347a1f3ca5f6b4ce279cbf28b2e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/beads-0.3.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "19a901c52946f1578db104ef1c74fe584d38ad62bebc6037756c3a5fdc88f150"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/beads-0.3.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "9c196ff131ed847dea462fd2ea870ea4a2e3d081aa71f06d0efe927bf7986723"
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
