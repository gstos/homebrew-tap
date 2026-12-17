# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.0/axle-0.2.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "545523c315f9a2514d4b599148eb7e7f2abfd589d7bff30fe27c5e462aa293e6"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.0/axle-0.2.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "df9638b3082f2c57d03cd7d0c77af18d5e8438a7aef39fbc950cdecf7f6f6311"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.0/axle-0.2.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "3b0db387296cd8a86d6732ae5fa94891baf88b374c04640e0df2b6328334523c"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.0/axle-0.2.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "a4de114e89544cc3c4e62843abd1396c62a91ece52da90a3f7a42c6b7f304b55"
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
