# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.2/cam_0.2.2_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "4da9262bfefe1fcbdd1f20185b292887cd00f9baa024e96044a065d7a155108c"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.2/cam_0.2.2_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "ac06cc7240baf606e34b07440ec45d2ca08f9e70c1a9a4a19f996c09280bfb98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.2/cam_0.2.2_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "bfc88628fcecb3c7457d4958552927d2280c5a0cbca9d67f8e526192993eedc2"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.2/cam_0.2.2_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "7502426917c43fcd668aa407c2f3dc64dd3728275b202501967c1435df3097be"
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
