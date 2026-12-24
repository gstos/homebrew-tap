# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.0/clutch-0.5.0-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "061dd74a2f4606710707845ba34459f439bc7e709db9201b65fa267880a577fb"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.0/clutch-0.5.0-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "453291aed009b1926a715c9e2a7766b84915d3712f6ad76515ce3efc560e876e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.0/clutch-0.5.0-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "33deae8ef603e745d212fd5a79959d564f63d718a01ee9a2b1ffad6459b0760c"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.0/clutch-0.5.0-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "1b10404a4278bca440550633ab908a2d45b0f3ad908d8a776395a5e198cc4307"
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
