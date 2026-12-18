# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/bl-0.3.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "2b26406faafdc3993aaeb8339a96902ab190ce225ce68f60be0a6373418d1968"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/bl-0.3.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "ff3a1b71cb8349e9ca4c084832aeea2839fc63b1ff219b3b4b0f69ecce806a6c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/bl-0.3.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "a2c88de1517c17b9cf1a53a307cba6f87868045bac61945ce1b51f45f1c7d99d"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/bl-0.3.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7e78b1034a130eeb68156bf51cc4be9c6adede4b5c63eabfce2709aee2a57efc"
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
