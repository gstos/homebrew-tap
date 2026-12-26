# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.1/axle-0.5.1-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "8ce0e94a1c547da855cc280f9904a88c9e2ab2efaf18e26c388ae7e05288d5b7"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.1/axle-0.5.1-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "39f1216a30e16de1de2d1e8ea40514ca610d6b5c72bc7f3152230af35e742830"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.1/axle-0.5.1-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "ebca0dcdabedee5793db8ec15cf77e8a887189ce49ad0ab6ab2ccf37f8d8aeec"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.1/axle-0.5.1-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "7311deb58f392f6e79b13df15760d79db42ab426bb1f350da4702d7eafc77f5b"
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
