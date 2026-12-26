# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.4/axle-0.5.4-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "3728386969c4a1f7b8f3891da86c08f9fd11416006535e6daa40ff46f81286af"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.4/axle-0.5.4-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "4661a5b67b55239982c1a2d853c07e7fca52ff961dde2d70b6bc3d411e9d2fe8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.4/axle-0.5.4-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1b2327a507d618c1e5bdfd3483ac570c40e6dcd2861eec73ca8c1def165cd85d"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.4/axle-0.5.4-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "3d96a87f8e22f27a1c4f9ba62cea843accdc2f9abcb2b47329e51fa51aff74a1"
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
