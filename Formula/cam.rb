# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.7/cam_0.2.7_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "2d02bf93eb915b4336aac94f39b2bdc75e3e56862c8393309aec4c97ab7e82be"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.7/cam_0.2.7_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "c774a1b2201b2cf3797aededd4ac711adbc39e9b5ddbbaef847e208f61b1da6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.7/cam_0.2.7_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "be808293171fc494ef6bb78ec387ee3aaa4f6aeea65c0e9f812a27fa17ca5f08"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.7/cam_0.2.7_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "86d68ed6a6a10046dabeca9e5d5824131fcf14db345f4887e5d281d5ee963821"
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
