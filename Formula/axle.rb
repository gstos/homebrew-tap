# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.1/axle-0.2.1-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "268b188714ba5e7c5c94b4d88069811442f73458efcb939d7ae5cecaa863adb3"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.1/axle-0.2.1-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "55dce6c57952047d54b28ea028dad5507ad074a2e6e0e11c63e06c9949e6b014"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.1/axle-0.2.1-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "e54d44dccaaf96dbb0f3c4dd79fbf7ba0b2c503766a007196d047bcb42133626"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.1/axle-0.2.1-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1600d9247794edbfb704794e8803a762a0fd7481942aa44369f411780be72dad"
    end
  end

  def install
    bin.install "axle"
    generate_completions_from_executable(bin/"axle", "completion")
  end

  def caveats
    <<~EOS
      To initialize axle in a repository (pure P2P or paired with a wheel hub):
        axle init --mcp all
        axle pair <invite|wheel-url>     # pair directly with a peer or wheel hub
        axle doctor --fix
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axle --version")
    assert_match "agy", shell_output("#{bin}/axle harnesses")
  end
end
