# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.1/clutch-0.4.1-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "d4c62b296830ce931b43ac139fe8c9fb9cc79013026b966c79e2b3a369f7137e"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.1/clutch-0.4.1-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "57cd24b4396f79d97f57c883a7c79f9f0b4cc7499c3b180dbcd1651192a06664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.1/clutch-0.4.1-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "02ac9dda68f14024d2c12f2cd3d05748e8c8189a44d22317fcd32823fdfc2aff"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.1/clutch-0.4.1-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "4ceef631ad23c8f6c71d0c6e8045f3ed02cd19625016dd939f36e310e5fec78f"
    end
  end

  def install
    bin.install "clutch"
    generate_completions_from_executable(bin/"clutch", "completion")
  end

  def caveats
    <<~EOS
      Bootstrap host templates and default harness config:
        clutch setup
        eval "$(clutch shell-init zsh)"   # or bash / fish

      Inside a project repository, scaffold starter templates and verify dependencies:
        clutch init --preset standard
        clutch doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clutch --version")
  end
end
