# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.1/clutch-0.5.1-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "29dc5740e0ceee2b3a0c249eec61dc0523ac970cb75cbaa8e1f505ff1be60fb3"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.1/clutch-0.5.1-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "46d42dca4e0926043079f2da484fad2b0f1342a1cf125ea4605d62d2f36995c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.1/clutch-0.5.1-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "f0d611a1701aac057471a33117b64a4a13aec8fae1f5850cb256856554c3c3d0"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.1/clutch-0.5.1-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "d080a9f89e93491d201d2850631d7831d0d62e145b65eb34a17d1f8427fbe09d"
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
