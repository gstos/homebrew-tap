# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.3.0/cam_0.3.0_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "9d19aabb5f05c699e66f88079fa2bb8a84bdb2832cad951f6e9c64276f4e4a7e"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.3.0/cam_0.3.0_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "7e00a9ee4aa4916bc76242a9a7c74c4250dda2621738261de961f0dddca270f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.3.0/cam_0.3.0_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "f125ed654c834955a213081818345d4867ff2d42d83311fc97b5e31542fdef1e"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.3.0/cam_0.3.0_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "a3bf8c64f101286f86d029ba517df40a5a017db91a3a81bf1fa9c1ede4ee385a"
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
