# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.5.5"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.5/axle-0.5.5-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "16ff276a649084914d6f6f03de90a1f38c4d35feb6c72bb5598222e2510a69e4"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.5/axle-0.5.5-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "94872c052e389bf2879b5c8fd85d8132288062f0757a86747e2fe082cf7876bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.5.5/axle-0.5.5-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "245dda17cd3a3519cf5c80203c493b30cd7fb56e1bf0aeac31737dde5b3e68ee"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.5.5/axle-0.5.5-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "bb34ac6954ae61f183665b9e688f84627a92e4ebee1da8cfdd107b00d9230162"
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
