# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.3/clutch-0.4.3-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "6cc3e920f0b79e54c3d64079242fbbdc4c11241ed7dbf9a9161fcc3342ba4ac1"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.3/clutch-0.4.3-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "49e53b40473e62eadc49c87c7f86fabe5e2dd5202b3544c461f50950214dc421"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.3/clutch-0.4.3-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "f3a5eff21df14d424e6d18fac2f8007c43ba494ab973c5be30775e0a5593a493"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.3/clutch-0.4.3-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5ea34407da0f05245718b44adde95d13fff0fa8cdbd8e4351c1c8c19bb780400"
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
