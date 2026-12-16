# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Bead-bound CoW worktrees and enforced R/A/W file locks for multi-agent repos"
  homepage "https://github.com/gstos/beadlock"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0/beadlock-0.1.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "b23cdd9fd8a2cff1207acce060123eeab00aa3a19ceaffb435f5698653e0a111"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0/beadlock-0.1.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "779b938a71b58d70ce54212d560f33c5337e7fedc9d68949b2619169f210fd32"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0/beadlock-0.1.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "af770b0b088c4abfe69ac91fc55c460cc90b1a536d10f36697b1f867745b93f0"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0/beadlock-0.1.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "112b2ddfc46d41c9da028fa01827a90d5233037bffbf614d82e8588260e7fbfc"
    end
  end

  def install
    bin.install "beadlock"
    generate_completions_from_executable(bin/"beadlock", "completion")
  end

  def caveats
    <<~EOS
      To enable automatic `cd` into newly created or resumed worktrees, add to your shell rc:
        eval "$(beadlock shell-init zsh)"   # or bash / fish

      Inside a Git + Beads repository, run:
        beadlock init --hooks all
        beadlock doctor --fix
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beadlock --version")
    assert_match "BEADLOCK_CD_FILE", shell_output("#{bin}/beadlock shell-init zsh")
  end
end
