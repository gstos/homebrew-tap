# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.0/axle-0.3.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "8a78720c471e5c45b2edcc883b21448314d9434fcc56208124fcd2ab830d0443"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.0/axle-0.3.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "29af023a1631e7f2024d4ae30a45c32d9c045a6758b4c8dafb17ee8f9fbb9136"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.0/axle-0.3.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "edea20b08ddc07fc7f89c39507138d00265eea14fa700daa16af9b7faf448542"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.0/axle-0.3.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "6d1e36116ed86532d2c2a43b448e849e5ec2a5365e8147acaf1df6926f10c3ea"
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
