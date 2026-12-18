# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.0/clutch-0.3.0-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "1f2d8e43858837bd970712b2dddc60ff40f7b97b23b31512ed08bb4a3e8afa81"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.0/clutch-0.3.0-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "ad0ec1026e71b467528baf109027d25f1cc81415f25bf513f9861ced61518a4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.0/clutch-0.3.0-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "0f85afc87d85b6643a31a53f75c488ac0b62faea3183f4d68b3d328254364aa6"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.0/clutch-0.3.0-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5339150c3aede7c5e358be62710e87afcf38231c079d7ee9a9bd647efa33138e"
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
