# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Bead-bound CoW worktrees and enforced R/A/W file locks for multi-agent repos"
  homepage "https://github.com/gstos/beadlock"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.1/beadlock-0.2.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5526b2113fa1eef6b451dff3f8d20567738490a4c6d35923a100ec7a72907997"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.1/beadlock-0.2.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1b4e2b20a597d0131bab42a85145a479d120cf35fbdcd77619edff443be16fb7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.1/beadlock-0.2.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "c44046ee81868d5451106c1f1a5dd0c047ec3f8ec4b448371a97718209bbccad"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.2.1/beadlock-0.2.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "42a4e93ddc9e162a6e2e29590c8f73e23731fd17ace9bff26b5785aae4bc7f69"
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
