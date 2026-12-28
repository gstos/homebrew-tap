# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.8/clutch-0.5.8-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "03da0c85b2dbfa51ddc164ff747450597079744bee0f0fe8625794cee8e4a05e"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.8/clutch-0.5.8-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "65120b71663cdebefad7fb5bdc8fd190c925d98cdfba962b04d09448c53445f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.8/clutch-0.5.8-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5e94f2cc73e9d3637ed2c954707d39f8a1e3a9857df556c016337bb1e528b5fc"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.8/clutch-0.5.8-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "7af982116b6ae668828d1d322eb4eec10814a807890046e98b31083a7f1edb9f"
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
