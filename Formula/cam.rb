# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.1/cam_0.2.1_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "987512c1c277e18647f499ad5d02419f02b78720ccd8d175ed11cd0f0f0aaf65"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.1/cam_0.2.1_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "5aee9a5af4dd6be49c4973f80d625d70509c0b578d20bcf281bc7a74991a1e6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.1/cam_0.2.1_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "dfe444df5cfc286046b963522b7df0e7df79790957cceeb419f10a4ecf356f47"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.1/cam_0.2.1_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "e839727fac07ace2475f74c064bc012a52939dd8eb3dd1ec2a6a6c3340d1b28e"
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
