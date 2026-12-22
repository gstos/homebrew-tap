# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.0/axle-0.4.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "546daa7e41f5cca0f0c9f45b96100261f844f3a56d9876ade283ac0021c7b268"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.0/axle-0.4.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "a3aa995525cebaabaa4b5e2f757b7cd18d044ca7e927b41dc7c5d1f68713a16a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.0/axle-0.4.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "8f2cb48eb2a91d6bc90645f2e3a01a90098b7023ab651743f6beb10a8757c789"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.0/axle-0.4.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "5af0f4e2f80ef26eb6ceb206a1a905af632a4d1aa29af93855ac58ac33f49fbd"
    end
  end

  def install
    bin.install "axle"
    generate_completions_from_executable(bin/"axle", "completion")
  end

  def caveats
    <<~EOS
      Quick start (macOS & Linux):
        axle setup                       # bootstrap dirs + install plugins/MCP/hooks/skills
        axle init                        # initialize .axle.toml in a repository
        axle pair <invite|wheel-url>     # pair directly with a peer or wheel hub
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axle --version")
    assert_match "agy", shell_output("#{bin}/axle harnesses")
  end
end
