# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Bead-bound CoW worktrees and enforced R/A/W file locks for multi-agent repos"
  homepage "https://github.com/gstos/beadlock"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.0/beadlock-0.2.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1352eae8b19d62f47a90374e6d035afe4dec21cf5ebc8f2f65bc02fb2218f974"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.0/beadlock-0.2.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7ffdc3a6f4179da09396e5a4e7c60aeb97548a1006706dd9c3efbf24c5aa531f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.0/beadlock-0.2.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1101c6fc3c4c07bbf5d9c9ee14dfe27ad645799868bd757efed5e92377d9c46c"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.0/beadlock-0.2.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "8de0cd438f48b00cb9d6646da5f86018ad0f8cc05d1cdf87a35caead220b4e48"
    end
  end

  def install
    bin.install "beadlock"
    generate_completions_from_executable(bin/"beadlock", "completion")
  end

  service do
    run [opt_bin/"beadlock", "daemon", "run"]
    keep_alive true
    working_dir HOMEBREW_PREFIX
    log_path var/"log/beadlock-daemon.log"
    error_log_path var/"log/beadlock-daemon.log"
  end

  def caveats
    <<~EOS
      To enable automatic `cd` into newly created or resumed worktrees, add to your shell rc:
        eval "$(beadlock shell-init zsh)"   # or bash / fish

      Inside a Git + Beads repository, run:
        beadlock init --hooks all
        beadlock doctor --fix

      To run the single multi-repo background GC daemon via Homebrew:
        brew services start beadlock
        beadlock daemon add /path/to/repo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beadlock --version")
    assert_match "BEADLOCK_CD_FILE", shell_output("#{bin}/beadlock shell-init zsh")
  end
end
