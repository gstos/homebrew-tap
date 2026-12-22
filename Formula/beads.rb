# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/beads-0.4.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "8107b9fcd00c67d08fafcd05fb9bf7fb6eba2b37dd82b1be7dd5f4abb2362c30"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/beads-0.4.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "ea70ecd05fdd77fbb811a4d014678f754b267605aca116621bad03583c00fcfa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/beads-0.4.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "0bef10ceb427ca6d19032ee29d9486349d49f66df180f3e85f973f278aa93bc4"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.4.0/beads-0.4.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "55026d2a6fa87803a453fa9d1217c0d22ef7a48cbbd0fa22658ee1d8de164010"
    end
  end

  def install
    bin.install "bd"
    generate_completions_from_executable(bin/"bd", "completion")
  end

  def caveats
    <<~EOS
      Run once per host to initialize ~/.config/beads/config.toml:
        bd setup

      Inside a Git repository:
        bd init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bd --version")
  end
end
