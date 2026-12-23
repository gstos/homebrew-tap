# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/bl-0.4.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "b068cd958283aec2d7178a8a54b2b17bb8ecd5adf9505a0586940a3bb2b8a0f4"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/bl-0.4.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "0fd566b6cca3f5771eca3d7d0dbf5aa62e80173adbeb4b43333518898d04bba0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/bl-0.4.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "88cdbb874438bf1ff14a2d864a7b1bf5f923589c78a8cb21e44b864bcc86f1fd"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.1/bl-0.4.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "daa55928569ac1b52034d97e2c617433aa64bc77e1a5e49c3d495fec1753b9e9"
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
