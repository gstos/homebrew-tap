# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/beads-0.3.0-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "483855f7bbe8e48a13cc017fda2ee64caec02c8f991a321852b88d1ea15ce5c9"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/beads-0.3.0-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "515e57ad61bd2207939529804bc39b69e450572c352b817f14ff190e3780064e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/beads-0.3.0-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5946651a8f8765737f7fa71092c4374613d6046cecffa6b8d63fdafad2c518cb"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.3.0/beads-0.3.0-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "a004eb4bf0e0f4769f45ceac4406cc94da67ca126cd2a5f6b3fcfbba4b4d29a6"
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
