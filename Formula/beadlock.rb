# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/bl-0.5.2-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "b031ee2f00e19509316f07fba49b36e09ce3549571016bb1ab0734fc4125ebfa"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/bl-0.5.2-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "55fb1a892fb0d1aed490054e7bcba59ef54c44424d6111f88d2afb494db48988"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/bl-0.5.2-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "cf099ec4938265fe04c19a7ec3d5648fb2125c407e98aa25673c1b3d5bca05a0"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.2/bl-0.5.2-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "a08cbea983cd88e3bbee327d2d564b504b687e8fd3927ca9e5db0807613b26ac"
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
