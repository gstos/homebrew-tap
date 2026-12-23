# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.4.3"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.3/axle-0.4.3-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "dde8ffca81c7c524505309d1418cf77316952779d13ad599cf4549627d7b8322"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.3/axle-0.4.3-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1d1a5288541dc5cd70615f47b434ac56d060439fce4452a696167d1050a837d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.4.3/axle-0.4.3-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "64fe62bf94472be729dba5fe6cae7b14ace01970738c6f51eca6ace71ac34a0c"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.4.3/axle-0.4.3-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1dd2bd0bd48c155b9b302d4e0ffc9ed2a59fe85c3c6b920403b0c72c0f78aef2"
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
