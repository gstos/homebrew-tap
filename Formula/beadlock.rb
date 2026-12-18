# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/bl-0.3.2-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "293e16dad94271e6044dc84cfd620f9f26e9b9d3ad1bb4d11e8b1b1c90eea4e4"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/bl-0.3.2-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "65d8844a15f45e3695be36429d5acca36bcedb4ccd42d991b08a752a5f2e142c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/bl-0.3.2-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f341f5a7deff9936cece3b22dd3bc29948c0e78efa4c5fa1ae0241ec7153ca93"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.2/bl-0.3.2-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "e94dd9e4a60d6e78d28d45f8d362af0272e43c4f7e5ec2c150843c71fa27b6d8"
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
