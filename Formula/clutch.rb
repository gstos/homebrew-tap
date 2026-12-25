# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.3/clutch-0.5.3-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "63459a72334e9e76ca9152c3d31eaab9a69d92c104188457376a6ee96c943cfc"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.3/clutch-0.5.3-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "07e1a626846a2b8d43a3d004928d2dba786e25d68824cc26c1efea88ba7d6e0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.3/clutch-0.5.3-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "7c8603f34a3c912fb41ecab29583022717b2a77cfba6577fff184830239b33f8"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.3/clutch-0.5.3-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "99853e45ed36de4d571e4676d85e68f48e63f38cd3c45fa7dbb7efb1de4c9336"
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
