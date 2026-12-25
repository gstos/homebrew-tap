# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.4/clutch-0.5.4-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "b6bde324b502c8ba634ff6b0190faa3f51b5146e87166165e1ec073c41f4d9cf"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.4/clutch-0.5.4-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "90b428b2754d428cc150cf915c925f3c2cdecb741c0046324d83e9dc577561ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.4/clutch-0.5.4-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "894c6793d5fbcd3aad735c90df681680d9a95213ca85cf2f10d74d17bf262ba0"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.4/clutch-0.5.4-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "08372e0e6775336bc09eac0b1e90405a3116d77d787f3630500324124e607086"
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
