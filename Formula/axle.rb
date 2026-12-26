# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.3/axle-0.5.3-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1c0ab2ba4009af17f6c7f409972955b511a0db297ef537f778f1f8e52e7f1a06"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.3/axle-0.5.3-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "85936fb0c2e6230a160b7fc087d2434dfe2009d9204ff0dafd99e947439246b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.3/axle-0.5.3-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "d9611712cddb75ecff3270dd6d1de2d416bc9124f50879c44f0da2a8591bceef"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.3/axle-0.5.3-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "65d5a7f0b81a7e8ef2b74e46f4b4e4dd7e6c2603243fb70aed12cbe5c29896c9"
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
