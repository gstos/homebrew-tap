# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.1/clutch-0.3.1-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "98de10f2327ba106671573d15ab59964747ecfb4a0a047e502bbc48c3488ed7f"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.1/clutch-0.3.1-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "a006a09c8fc62b62f001dddf656b655583d5d52ee752dfe6aeb1c8deddef075a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.1/clutch-0.3.1-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "a3fdcbea6266ec6ac325e119d70364a2a77f7ae56ec85bcb437791164a1e3b26"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.1/clutch-0.3.1-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "2b0b9092acd124c64df8f257205ad0e6e0935c00775b72de4a4c16e032cf51d8"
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
