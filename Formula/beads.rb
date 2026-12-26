# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/beads-0.5.4-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "3353a4be55d768100221f26f87e3bde2c991c2583fcf3a90cc83fbf77659f1a7"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/beads-0.5.4-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "0f6999f058177f0b57cdbff1f93b52d9662bc373e74c74d6edd3e6fdaa6d30c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/beads-0.5.4-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f424e1cb56cc8dc0321b549a97749d1405d8bba77944eb36bea2e9019496dcf8"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.4/beads-0.5.4-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "109fccf1b5849bdc145e8c2a2ccc276b37447dacb6eee4e684b145943bfaed95"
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
