# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.4/cage_0.3.4_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "c3635e05536a7686b1e395c952e08e0111833b5b48fa48cbf285f1e9387dce22"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.4/cage_0.3.4_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "75db5482a756addbc4d03007eb229f808983666505d2d5b4e487ef338f3946d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.4/cage_0.3.4_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "371d5472881d4aed9981fca67b2f26946053b6494e531e3985ffea593499340d"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.4/cage_0.3.4_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "d82cfa1f66c41f8d0147d5ba0b8be95118b2e3721db5ff94786a8da66ce09888"
    end
  end

  def install
    bin.install "cage"
    generate_completions_from_executable(bin/"cage", "completion")
  end

  def caveats
    <<~EOS
      Bootstrap ~/.config/cage/, starter tool definitions, and harness skills:
        cage setup
        cage doctor

      Provision managed environments:
        cage env install pytest
        cage env install playwright
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cage --version")
  end
end
