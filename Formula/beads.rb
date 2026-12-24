# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/beads-0.5.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "dcc727c1e0a1d5b9c2959090ac8fce7c79db0daf44314850fea80df42382efc7"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/beads-0.5.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "8ebf00e29f26e6435ad671aa9b753e0a84d3df0f7650671f64f22fd5abd11b9b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/beads-0.5.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "478415f6521d03471c598151e1973320efdcac447ac42eddb27e7821fe84f00b"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.0/beads-0.5.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "1847b5f9a1f63804d606cc5863c05151558cf4a263618adf074eec55d2a8ccd3"
    end
  end

  def install
    bin.install "bd"
    generate_completions_from_executable(bin/"bd", "completion")
  end

  def caveats
    <<~EOS
      Run once per host to initialize ~/.config/beads/config.toml:
        bd setup

      Inside a Git repository:
        bd init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bd --version")
  end
end
