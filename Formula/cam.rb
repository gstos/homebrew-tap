# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.5/cam_0.2.5_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "6d95ab2ebd8b3abd3d83cc75cb1a2fc37a1ea31b021066c3d32e6076ee65f170"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.5/cam_0.2.5_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "73ce93b5497f75ef5902605f5adb40e8859641c7233b9500b330a9a5e38ded9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.5/cam_0.2.5_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "325ea09eac34395d99cc4fbcf4caafef12afa187b62e35865d6a5b65f202b95f"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.5/cam_0.2.5_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "2ea945a00a589deb5d736b0e8b6a95cc7276133df386c8ed92ad4deb1a482b31"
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
