# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/bl-0.5.4-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "686e8a1b0afd434c4a489ef77d042511825ba75924531e7260d1b417a8568fc9"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/bl-0.5.4-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "009d29aa552502e26abe6bd642887ce79c4c9f2b8fd84063898b34e569655810"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/bl-0.5.4-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "d4b14b21d52bb5c68e459599c2f7166a53d5ab1d251110a745a50aae669384d7"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/bl-0.5.4-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f170c41b4ac23be8936cea20f2be2ee6081c97ed06ff85042ebd87938038d80e"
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
