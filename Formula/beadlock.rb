# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/bl-0.4.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "6b1deacfc0bda3b50f3e1bf283ef6a66c41b51f242481f2a7af41b6ebe7874ae"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/bl-0.4.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "99bc8b17a6ebfb16b69306773dd33e30d92d53ce52b836f0f1b6d2dd9aff5da1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/bl-0.4.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "a31989079585b4a08e47b6344874d0d032a3fe12b9fc3c4d74b8f2996ecb2ce8"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/bl-0.4.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "44c309068d0376ed8af4c8512e0166cd98f8c2d92ab7fb3dd6c146e6930fdeb3"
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
