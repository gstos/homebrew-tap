# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Pure P2P A2A v1.0 device (ACP bridge, interactive session mailbox, direct pairing, outbound client & MCP)"
  homepage "https://github.com/gstos/axle"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.3/axle-0.2.3-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "c66d83633642aef1cd3ff422569686d8e70dcc336e1eb3f529b9812f0cec9b15"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.3/axle-0.2.3-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "40639ddf3140313c3f4ba8cfe071b82a726b56042162952d00191a9a24e9f7a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.2.3/axle-0.2.3-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "cf0beccfca8239c913fc414faae24ed4a0780ca1c59273e55a0abb017235cc4c"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.2.3/axle-0.2.3-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f51283c57bfdf9e4c78dced42fa98f39ad478e8b152b245145fc1e2077d5903c"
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
