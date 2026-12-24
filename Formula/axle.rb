# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.4.6"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.6/axle-0.4.6-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "7fda3fac814bd1c7ceda8983ec8c4a82b384c86a569cb169179d1b1d81773f97"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.6/axle-0.4.6-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "43e89311530dc050307e14558f77cc1836c7d3ab1d282053f803417b96e22483"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.6/axle-0.4.6-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "e6221f8cbf5858668d100d0dc69a46ffcf557103acfcae9df326bb034b324bb6"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.6/axle-0.4.6-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "4feee0c2609bbeeccb6937bf5bf96821692b68e7b16ec58c3b42f36f1428c4b4"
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
