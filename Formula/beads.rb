# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.6"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/beads-0.5.6-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "fa1b91ce6b48027627f511240e3cd8efa078651c9c049a30013b1070cfa38b08"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/beads-0.5.6-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "80c2bddfb3d1ac511d9f0c8bdd81cf22900f706b5bb24a50cfc15f657e118914"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/beads-0.5.6-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "7356ea05209ae6ca03bc10a14ecd780a09e6b8f1c9aa887606dced0be6c5bec7"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.6/beads-0.5.6-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "d746da6e8d7720c9b2d857eacdaf1c7aef6e6df0e4cb4e404c7518e6d976a206"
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
