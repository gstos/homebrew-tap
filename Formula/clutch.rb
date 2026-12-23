# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.0/clutch-0.4.0-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "be31cc59b717ebe67347a768a540791080a1b99a6a4e005d8e9a8c387500be4a"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.0/clutch-0.4.0-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "ea4453a6f81c1702b5170886c4ee4782771f1e1f1527627e9bb0c43004b43acd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.4.0/clutch-0.4.0-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "4fbd0ac8be7d496c39dd40a0194d28c169c954226d2f6a917ed945771e75c634"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.4.0/clutch-0.4.0-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "583de6ee0815e884cdcf4e782fb085cc8befa661d69f8ba293dc23acfd6c0da2"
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
