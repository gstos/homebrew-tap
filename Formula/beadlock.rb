# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/bl-0.5.3-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "79ca0dd772aa67d65c20a2ce0066db580461fb1905846151748fd4a153470d98"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/bl-0.5.3-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "e88dba04a33854a025659f100ab94b172e3864733714dab45f6e9f5c65a2ffb6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/bl-0.5.3-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "2e6fbbd909bb74401a66c96d67ce925dde39ce86df2bf9458d1817bf3ab160a3"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/bl-0.5.3-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "aca1b86c09e0a6511acff4ac7c64128c67e51668e46700e14ca11682e4708a25"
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
