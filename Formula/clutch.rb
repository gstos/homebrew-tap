# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.9/clutch-0.5.9-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "94c36bc474ea2413e0008858beaa3d81d7bc9fb21be3a110460ccea98053156d"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.9/clutch-0.5.9-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "38663b561c40fbac9c752cb855d77df2af3682b617d97352bf3391cf361a8de6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.9/clutch-0.5.9-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "b0fca164867129f506490fbe3ec537170d09a396e284b736ac4e9e043d58546c"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.9/clutch-0.5.9-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "40f9ac58e081fe3a1c23ce6b365d73afa58f91097c9327c980311c5c50f37941"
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
