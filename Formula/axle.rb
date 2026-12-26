# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.2/axle-0.5.2-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f3dda34555031127da44b6cdb2c28093720f7109201f55472ba2085cf7c12f48"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.2/axle-0.5.2-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "75869763f38c309f05263ac4e33adcc263b7024eca26f76d64044280df17da21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.2/axle-0.5.2-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f5bdf02b19ae4c05ca973671eefbcd44cd71431cf437cf4835041e511ac80c44"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.2/axle-0.5.2-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f9432d8309104497aa5063552e9435ff9d48eae4d105e91e4a4e845e6dfd3274"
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
