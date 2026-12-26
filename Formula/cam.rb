# typed: false
# frozen_string_literal: true

require_relative "../lib/cam_github_private_release_download_strategy"

class Cam < Formula
  desc "Shared, harness-agnostic project memory (decisions, gotchas, logbook) in a hidden Git ref with SQLite FTS5"
  homepage "https://github.com/gstos/cam"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.4/cam_0.2.4_darwin_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "b094780dfd16cf5a41e68e1533632ae4e901ac8b1f6c543f6d0e094003f57031"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.4/cam_0.2.4_darwin_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "bb7bb9bdcd66ceb70c0eb58131ec1e77bfa760608fa2de8de8f4765b94416465"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cam/releases/download/v0.2.4/cam_0.2.4_linux_arm64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "e537ecb3d850a8e64c2eed1fac1dda7a0b44fd9e81d585621fe7aa8e45a32030"
    end

    on_intel do
      url "https://github.com/gstos/cam/releases/download/v0.2.4/cam_0.2.4_linux_amd64.tar.gz",
          using: CamGitHubPrivateReleaseDownloadStrategy
      sha256 "37629209b293dd25dc0b394fdb77d24467a5f938679df6bfdd87b6a5869fc769"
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
