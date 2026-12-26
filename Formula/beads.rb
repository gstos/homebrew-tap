# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/beads-0.5.2-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "9bd12e5cf03afa9c1e86c24a40f14e537b0d2b8c81229b8dab088ff4cf1dfc7c"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/beads-0.5.2-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7266322ade35bd32f33cc219b306ff7bd71a7dff2f11d02c12102564b5af2a0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/beads-0.5.2-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1d56dd2d325ecf8c3698e3f84fd9b196b4cda10bc7a592fb670fb01cdfa7dcde"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/beads-0.5.2-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "699771a5525e1bd91fe3a7f0e20a1edc160ed12a999ccbde9c7240fd3db0794a"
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
