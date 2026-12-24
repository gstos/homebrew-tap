# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/bl-0.5.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1248eaa78e5305695f597712601636aad1ff267add9e4aad784f1090968ed015"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/bl-0.5.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "137924bc6a76f948e1ead7a78f82841e0e576008645a4f08dc54f35e20f42df3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/bl-0.5.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "da6a865f3a00e196884fb68bb827149ee4d0dcfe764ea8bc82fb980674fc62f6"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/bl-0.5.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "04d951fae593487cd39267008332619b10911980bba9c465edc93e681aab0cd5"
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
