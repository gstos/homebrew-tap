# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.2/clutch-0.4.2-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "c377693689f8d95380141a068ed3f44a9faf9daf5a3925075beb99c6769c18f4"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.2/clutch-0.4.2-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5e30ac2bb631d8b78ce9f1a9a21f7cb51eb89e20d4ed126a141d43d2d0b01b2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.2/clutch-0.4.2-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "cc6ea9bd0ffe4636c81eefb2d05e972d86f41d85a65f98642d8fb4800f7c65ce"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.2/clutch-0.4.2-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "2fbd0580fb115c0787ce4334f7dbaedd509ebb9273394278d4fa2584121b6ae8"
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
