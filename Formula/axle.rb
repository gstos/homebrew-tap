# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.2/axle-0.2.2-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "44efb3923c23d8dd6ae7e7b65e2a1fc49d10104d0609c6cdb5e3e7d80a32f362"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.2/axle-0.2.2-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "85d8c246e6c4fd4a1edba067cb66381e0ba44d2c440ed4226ee179ec391cb71c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.2/axle-0.2.2-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "236b5c5d94e1bd63d765de4ad8ab71dbfb008b8254610800895c7f431ee71947"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.2/axle-0.2.2-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "7a7c08c8fda98f6eec7247bcfcebd9b148af4b68edd1c4c333ee01cfe6e92e59"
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
