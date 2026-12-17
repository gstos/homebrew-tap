# typed: false
# frozen_string_literal: true

require_relative "../lib/beads_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim, Dolt-free, Git-native issue tracker and dependency DAG"
  homepage "https://github.com/gstos/beads"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beads/releases/download/v0.2.0/beads-0.2.0-darwin-arm64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "c72fd7cb3c67c30deef266ca629547b91f93198292497cf667fc41c275409f83"
    end

    on_intel do
      url "https://github.com/gstos/beads/releases/download/v0.2.0/beads-0.2.0-darwin-amd64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "9c3c816972b7643b63f408de1b45794e9553538990ecfda6caf81add5e501448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/beads/releases/download/v0.2.0/beads-0.2.0-linux-arm64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "a297f61e93d0b1869a328b7db3f2914ca13d3e869dbd27dd6f8b2724c51c45a8"
    end

    on_intel do
      url "https://github.com/gstos/beads/releases/download/v0.2.0/beads-0.2.0-linux-amd64.tar.gz",
          using: BeadsGitHubPrivateReleaseDownloadStrategy
      sha256 "e7e284ab98d4ea3631f3ded8d48cac86c41135ccb1348c7746ec8ca286b2afbe"
    end
  end

  def install
    bin.install "bd"
    generate_completions_from_executable(bin/"bd", "completion")
  end

  def caveats
    <<~EOS
      Initialize beads in any Git repository (zero working-tree files, zero Dolt):
        bd init
        bd doctor --fix

      Transitioning from an existing Dolt .beads/ project:
        bd import --from-dolt --export-memories /tmp/memories.jsonl
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bd --version")
  end
end
