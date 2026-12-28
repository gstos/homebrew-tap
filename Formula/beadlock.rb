# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.5"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/bl-0.5.5-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "826ef14badf44263d0c22285ec76c20d86e8d3fa4b54931562acd4fc471efafd"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/bl-0.5.5-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5a2c1f045dcf22961be82cc3e353f24174e7eff6c8788c03cc8333a7c2a57ce3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/bl-0.5.5-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7bf2e3714aa5ce46b5beaba59fc22e540fd9f1f4d44f119ec853c5c6c0b809ce"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/bl-0.5.5-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "48ab0b9ec0deeafcbe737f223070d4bfc0ed37531c4ca941439d1d7ad24c64f1"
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
