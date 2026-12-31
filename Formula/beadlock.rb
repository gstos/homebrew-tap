# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.6"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/bl-0.5.6-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "03cc148558a0eac8ccf81b343a9bce2f990255f355d6bb48336189a766df6c1d"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/bl-0.5.6-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "73de9ff13821b66943dc12dd9761eca1a87a179a7d4337edddfd85eed74d68dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/bl-0.5.6-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "595584f2db34c4c600458810f184c7d1bc9accc180f3fd881fb7010fe1013fd7"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/bl-0.5.6-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "aae39e3f239c336cd6dde079620977beac35725fed22cc9902929270fa19381d"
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
