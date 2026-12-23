# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.4.5"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.5/axle-0.4.5-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "52da35895b0c9ec17623956a2eee34c45d65f6509ba63546d729cbe14b6aa485"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.5/axle-0.4.5-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "b74f2665eac450d5aab6bc49eb2bb667415b012896ffad2889decd70984fefab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.5/axle-0.4.5-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "751b2be929bd4e336c86d9a80008837de3d52c7b0bfdf0a2e12ee12e3fa9fdb7"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.5/axle-0.4.5-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "347571b0aa14523a467b65e47cca3ebbbfcf814736c82cd920022dcef08026d5"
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
