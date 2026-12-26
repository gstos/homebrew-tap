# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/beads-0.5.3-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "9799605b30e84ba85d9cd79759b794ff439cef1abc7b8b7163ae11f8139a5bec"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/beads-0.5.3-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "9943037ea0dcdfb47d60322028e24948546c67e9d336dfaaf95376137d79d1de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/beads-0.5.3-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5d0bd2b811e6c8f4cea365f9dbd498c8b9622a2aa4c71e63f3330d8138a1e5bd"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.3/beads-0.5.3-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "6da9ea7a26f1c0516b9356d1cd0650e526a8128389f255964fff3845cccaee2a"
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
