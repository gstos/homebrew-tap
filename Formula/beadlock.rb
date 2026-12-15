# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beadlock < Formula
  desc "Bead-bound CoW worktrees and enforced R/A/W file locks for multi-agent repos"
  homepage "https://github.com/gstos/beadlock"
  version "0.1.0-rc.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0-rc.1/beadlock-0.1.0-rc.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "6347b4226905c726d468d59ebcb2f9bc283c21f18b75c21ab1d67ffd55f00613"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0-rc.1/beadlock-0.1.0-rc.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "058539095f744fb30e91c10180bf22a26ccd12de07e90410432041b7f4c1d73e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0-rc.1/beadlock-0.1.0-rc.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1f098eae3349d319fe82b3e058b603dc23561e9f54af4de78f9230dd5fc82cd0"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.1.0-rc.1/beadlock-0.1.0-rc.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f625254f3ebbf176dfd94a8b9e1e337bd966ca068749c67fc903cb67187a69e6"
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
