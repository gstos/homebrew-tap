# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.1/axle-0.3.1-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "6d85645bf3a55e6abc612734bfd761ca3f8c935fabee63c278fb7339cd9f26ba"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.1/axle-0.3.1-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "e92c2230fc218491adb359ebabc17cdfa7d57e091948fe08485388c52d1681da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.1/axle-0.3.1-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "acf4d27b4cd7b276ba61280e46cc9bd0f2b644cb40fe958758f0be2ddf697e4d"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.1/axle-0.3.1-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "3e4c878907ccc3f1cbeea28f4b5e27ef9c6c5a00af632c63a9e1ac18e25d4951"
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
