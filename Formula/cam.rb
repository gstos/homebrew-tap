# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.8/cam_0.2.8_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "a8bee0d25959331e75b102955a64e681f0e03d6c46dd90350d04ae6f769432bd"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.8/cam_0.2.8_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "d92afc11c4ad2dcb50d8a642f43fcb33de529e94fe76592a651c48254d6a8c3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.8/cam_0.2.8_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "63f6fa5588c2617ddcefdb2a8a3d8d746ee5175f9b27bbde9a9a9f0d551837dd"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.8/cam_0.2.8_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "44779b6fcb0b0bed600359566d98bb2d80aadf7a54bcdb06316f62757e67bf88"
    end
  end

  def install
    bin.install "cam"
    generate_completions_from_executable(bin/"cam", "completion")
  end

  def caveats
    <<~EOS
      Quick start (macOS & Linux):
        cam setup    # install plugins, SessionStart hooks, MCP server, and skills across harnesses
        cam init     # initialize refs/memory/main and read-only .memories/ vault in a Git repo
        cam browse   # open the interactive Charm TUI
        cam doctor   # audit store, SQLite FTS5 index, frontier, vault, and harness plugins
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cam --version")
  end
end
