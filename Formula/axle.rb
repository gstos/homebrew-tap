# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Agent communication & A2A v1.0 routing plane (ACP bridge, single-port registrar, outbound client)"
  homepage "https://github.com/gstos/axle"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.1.0/axle-0.1.0-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "047cdc4d7c5c7f1292813efcf7a0c721fa28c5c94df7ad076a9e6ccbd81b8eeb"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.1.0/axle-0.1.0-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "1a450447878ad68f45cd7251c331e3469f2e8f5aff82677af516d15bcfb8869c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.1.0/axle-0.1.0-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "0b98d98160035b534a6e36b7d8ec01ac7ecdb785d595f65b97c4514b96c9102f"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.1.0/axle-0.1.0-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "f489c812288c5f1e1b7d955937bf5c6072fe6331bfa6d958fed24017280c0809"
    end
  end

  def install
    bin.install "axle"
    generate_completions_from_executable(bin/"axle", "completion")
  end

  def caveats
    <<~EOS
      To initialize axle in a repository and start the single-port Registrar (127.0.0.1:17420):
        axle init
        axle registrar service install   # or: axle registrar start
        axle doctor --fix
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axle --version")
    assert_match "agy", shell_output("#{bin}/axle harnesses")
  end
end
