# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/beads-0.5.1-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "c8610aa52c3a7c8cf6a4f4bc606f539626bda218dbbdd2e0eb45afb674b5054c"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/beads-0.5.1-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "2ccd4b82d2e4a8602295119a52aeb8251fdda97be09a2923391bc94bafdba128"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/beads-0.5.1-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7951ac034406f63da5c2a858e8233ee255b1328112a1358de9e78efa4321e7f4"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.1/beads-0.5.1-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1f21eef98a903936f1a482764fdb576dde2527e9a55eefe6c2368ec431fcd312"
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
