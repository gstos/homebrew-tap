# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.0/axle-0.5.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "b53bc03c3cf79a98cf210a9f3dfe9d48dec70aa90af9425b4794d574202afbd5"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.0/axle-0.5.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "6c8465b5ddf4e0eedc969c856e0f29687a37ac190b77e654d2afb1ac8bccb015"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.0/axle-0.5.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "6e3ba2e0a73135ad4b4fbc8940019038c1ec7d9561e9e60687c064d422d92618"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.0/axle-0.5.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "554dbd49650e9a3ebe49e2fa81050aabe3a99ae1a34eeaea6d13f91a3d4fd900"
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
