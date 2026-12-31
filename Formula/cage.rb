# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.5/cage_0.3.5_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "9e0b9ed5072fe49e5271e86479bf8d30348914897af4695832a47fc565d46bee"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.5/cage_0.3.5_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "9db9996f61a782447d379d70a4c293e2675131470d60cdbc8e21c4220ad07623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.5/cage_0.3.5_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "38bd0df6b2f3915efc97edd3783fd7b5b6be7b4f39786485e2263e5258ad2294"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.5/cage_0.3.5_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "e24335c14eee66553e5800b5e804d3b5b7b6332ebdb5670e30b5daf19a0dc0a3"
    end
  end

  def install
    bin.install "cage"
    generate_completions_from_executable(bin/"cage", "completion")
  end

  def caveats
    <<~EOS
      Bootstrap ~/.config/cage/, starter tool definitions, and harness skills:
        cage setup
        cage doctor

      Provision managed environments:
        cage env install pytest
        cage env install playwright
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cage --version")
  end
end
