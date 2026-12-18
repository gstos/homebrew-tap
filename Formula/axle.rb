# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.2/axle-0.3.2-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "17928974b5ca0cc45adda6408a5e08aa793932d70a1e363cd8c6837930f1fa23"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.2/axle-0.3.2-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "b3b65b4880f8b986a86c04a4c436dc5051bdac0e175f33663d953639f8f49311"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.3.2/axle-0.3.2-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "44040bf36ad77b498e1fcd58a737e2065b580378f58ac0636d9b7c33a273c000"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.3.2/axle-0.3.2-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "47164fdd99fbb6f887dac0969ad2f3011c65f83cba8e29ce7600bb4ad33c718e"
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
