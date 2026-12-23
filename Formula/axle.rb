# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.1/axle-0.4.1-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "4bce5224383e3874873c2e96225de8fce3b04c8e26b1f5611b086e3dad7f2e3b"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.1/axle-0.4.1-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "62cfdd25ae5a4a5fd4fb0e4e70a1eb00235f4602ea527ad82335bc072e8546eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.1/axle-0.4.1-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "62981e2327a9296814760e88ad9d36e29c313ee228c6d48a969053ec2a542861"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.1/axle-0.4.1-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "5f79a8597c0254f0dbdc23f69fc6f7f1c523564c8ed5e8d7b6dec7096f2ff897"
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
