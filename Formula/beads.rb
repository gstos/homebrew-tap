# typed: false
# frozen_string_literal: true

require_relative "../lib/beadlock_github_private_release_download_strategy"

class Beads < Formula
  desc "Slim Git-native issue tracker and dependency DAG (bd)"
  homepage "https://github.com/gstos/beadlock"
  version "0.5.5"

  on_macos do
    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/beads-0.5.5-darwin-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "f846f6f39e649f5d0f516aa6ef4527c56944613fe7ed943d5ce64a402c462690"
    end

    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/beads-0.5.5-darwin-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "60e86518d44993cdd4eca417f262ac30527749b2e2eb416450f5d44e711f67d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/beads-0.5.5-linux-amd64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "5a8359665bf60b2a1cf3e0190ca441b8231bf4deb1114a0786ee7e3c6bf098a3"
    end

    on_arm do
      url "https://github.com/gstos/beadlock/releases/download/v0.5.5/beads-0.5.5-linux-arm64.tar.gz",
          using: BeadlockGitHubPrivateReleaseDownloadStrategy
      sha256 "b3992825048c017a4799fe4315c7ca873fc3c387f9b01c3d931024db584fb00b"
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
