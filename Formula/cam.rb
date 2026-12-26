# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.3/cam_0.2.3_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "6b7154106b1503c6e9c95c8f128c146e4d1dc8a39d677694dcc47aab3fd086e9"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.3/cam_0.2.3_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "2abf8aa1379e63193866b0f89fce0813ae83d20d84dba05e9a0599726d14efce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.3/cam_0.2.3_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "bede511569808ca69a891a46a8a89b96bc90471248c0b8b6c07f1504e0e7acbc"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.3/cam_0.2.3_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "dd54c69950a7dcf71d67c6a2b7b911ce3206dcf0ba933d7271a26b76303222ae"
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
