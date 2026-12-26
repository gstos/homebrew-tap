# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.5/clutch-0.5.5-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "1bfd77cb608eed1b0e4cd9627b453dc484839da7bfc2c8dca957754e50a1a451"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.5/clutch-0.5.5-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "d841c0ce341b81622a7292d9ed7fa9a57d9edda1e41acbb4455a489ccb6ea822"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.5/clutch-0.5.5-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "a4717cf07d7042189ba74f45ba5ec5c5e6da90eb30b628dbebd53f5d0f0e7e2e"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.5/clutch-0.5.5-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5a892e7e2416496bb51966b3224573638e621a2c437bdf2b42bb6ad0b363299a"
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
