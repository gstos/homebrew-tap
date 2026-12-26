# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.6/clutch-0.5.6-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "4e3907aae005530d25cebc9187242a123c158507b7e0146b5a9e00864209ac1f"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.6/clutch-0.5.6-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "27727df34184af8f09792ba5c6df5fcae41242d9a963de42a9897b29adb49abe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.6/clutch-0.5.6-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "9029c79be496bccebef99dec3c5d1508a9db3bc787cda0b1b63e842164ba6c62"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.6/clutch-0.5.6-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "18b91ccbddde432e1a89bd881e5f652a5aa026e81a051fc73bff269922ccf92e"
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
