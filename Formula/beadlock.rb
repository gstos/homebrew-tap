# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/bl-0.5.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1453fdd30d392ee70fb63414b22f0519173efaf3f0d963ffe6718ac4f4d8f17a"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/bl-0.5.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "48c6a9200daa7d9cad8b7992da00e8c3b0374209aa58f70fc3d82e197dd3b770"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/bl-0.5.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "a057d4af75f5072f120ac865e65bdfa99671af7b0ec3600001e43f6c0d44288e"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/bl-0.5.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "33ee7ad286eb83e0bd128f76e370e2e47b5de0f74146364061cceee5baefbda4"
    end
  end

  def install
    bin.install "bl"
    generate_completions_from_executable(bin/"bl", "completion")
  end

  def caveats
    <<~EOS
      Run once per host to initialize ~/.config/beadlock/config.toml and native harness plugins:
        bl setup

      Inside a Git repository, initialize bl in one shot (no doctor --fix required):
        bl init

      To enable automatic `cd` into newly created or resumed worktrees, add to your shell rc:
        eval "$(bl shell-init zsh)"   # or bash / fish
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
    assert_match "BEADLOCK_CD_FILE", shell_output("#{bin}/bl shell-init zsh")
  end
end
