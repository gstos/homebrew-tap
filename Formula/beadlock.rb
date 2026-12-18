# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Unified Git-native issue tracker, CoW worktrees, and R/A/W file locks (bl)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/bl-0.3.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "60774aa5096cb05c82e5f4872c215edca29825368ac8491c7a91a2a730897a7a"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/bl-0.3.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "e2e461f7f6623828bd8359e9d471c9b64cca541fc3d8029b88c906dbb376ba2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/bl-0.3.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "464892e41a54a06de032846948739ef9d9780d00909e38bd30231536d331b34f"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.1/bl-0.3.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "d987cee3b8fcd07f1e57df389f450e727c77fcca565e494729f6c6324288716f"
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
