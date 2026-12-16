# typed: false
# frozen_string_literal: true

require_relative "../lib/axle_github_private_release_download_strategy"

class Axle < Formula
  desc "Agent communication & A2A v1.0 routing plane (ACP bridge, single-port registrar, outbound client)"
  homepage "https://github.com/gstos/axle"
  version "0.1.0-rc.1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.1.0-rc.1/axle-0.1.0-rc.1-darwin-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "d2d5e1e5d3e0fd78a091f6d9363b3974a07a8afdde59882631c5d3507e41d601"
    end

    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.1.0-rc.1/axle-0.1.0-rc.1-darwin-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "b72b2fca69402983b7810c13798d15ab81a6f3cdbfc4823164a4c3ab16f313f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/axle/releases/download/v0.1.0-rc.1/axle-0.1.0-rc.1-linux-amd64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "c02ac9dfcb3533f6ab9da9507d99e3b85a93704850b3547dc4d64dded5673acb"
    end

    on_arm do
      url "https://github.com/gstos/axle/releases/download/v0.1.0-rc.1/axle-0.1.0-rc.1-linux-arm64.tar.gz",
          using: AxleGitHubPrivateReleaseDownloadStrategy
      sha256 "e1546a89ccf2a7a6d477788436f8d6bca1844f375d278049648c2168b4b8ca3a"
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
