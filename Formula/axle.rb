# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.6.0/axle-0.6.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "ed736f99feb0b95dfaf54c740d715f2e10aefca01caffb83323f953d08020595"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.6.0/axle-0.6.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "def4ea7dd315250b55826222ba77a53633abc2df5f0adbcd4152ed72f4a05b25"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.6.0/axle-0.6.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "6c5e977aee860bce008f6b524caf238cfefd3ac92b207378d187075fe007b5ac"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.6.0/axle-0.6.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "2d42bf152ba4cae6e25d62acd7db7c670737fe359f5558e88a14479cec71ff2e"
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
