# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.6/cam_0.2.6_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "89a429d3113940efba53568e2e82eb1c64fffce28431a0abcb24b1a850336f67"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.6/cam_0.2.6_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "e548571433e176c2e6dbc55ce0a0c384ef071f504fbab9c43df7d1764bb127fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.6/cam_0.2.6_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "cb19be83729d4527d483086c2969b0f8dc1a1a7eae573a77f22afa00cecd2b52"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.6/cam_0.2.6_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "abdc438e281c7840df6389191729409aad75351ba59acf17832cd54ca67c944c"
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
