# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.2.4"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.4/axle-0.2.4-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f45975c57d154a86054873f122d078562fc9c34c06a7d76326021d011feea91c"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.4/axle-0.2.4-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "9445cc6ec8de575472f7dd4fe310cca4a1334ed9819e84f416301ae87dfbe939"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.4/axle-0.2.4-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "9f62f3af18b1b5e30e8e028edd3395c518618a56839a44db64f81b60427eb471"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.4/axle-0.2.4-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f81863fc1202404756768d23e37aa0e1f73d95218e9663e350964168ee69270e"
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
