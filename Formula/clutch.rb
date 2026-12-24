# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "Daemonless Universal Agent Launcher, Composable Template Engine & Wheel Resource Layer"
  homepage "https://github.com/gstos/clutch"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.2/clutch-0.5.2-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "67822fe10293c1e94f308d20bdd69b89a796e7c6dd69c18b62443bc236d41a46"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.2/clutch-0.5.2-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "c25727247dea0a29f6466d39b87cba08a152567ed260cb9212bf647ccc40bf2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.5.2/clutch-0.5.2-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "c71b7b4e6496ac89d6947a58c26d3a2e9c02df62daaffe105bf27d750b0bddfb"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.5.2/clutch-0.5.2-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "ad115c97f67806ef5e91a4c8b03745e77daca2c7ceea55b8565d9c616af2c879"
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
