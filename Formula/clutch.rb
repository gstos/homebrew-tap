# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.2/clutch-0.3.2-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "6d9ef610cbd174607951f9fec351c4cd67592487aca434a8b88890672c8171e0"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.2/clutch-0.3.2-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "78c9d09d1132ebd2a0f2f8fc52a0ace3a1aca6a7a9c46b7153183ebd3abff0fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.3.2/clutch-0.3.2-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "9a0273cdb4d93b357b32c51d312983f2af3d300bd56c8facd5e0d36f181a8bbe"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.3.2/clutch-0.3.2-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "b2000f16327b7896874f46ce1c5f762187cb7f1a7a08d9841cf8eb3ca5196575"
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
