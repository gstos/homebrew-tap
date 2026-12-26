# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.2/cage_0.3.2_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "a29de711d8850ed36558f9e46a53f92d4e287b487f0d72733f059bd2152f1cbd"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.2/cage_0.3.2_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "be734d0099d115e2e7f62c71dab0e601fe342390157ec3e13ddfcea57a6f138b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.2/cage_0.3.2_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "178ef85bbb6b1d2bc4ca80ea53d0dc4b7987f1b191422499639e852a8eeb15e9"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.2/cage_0.3.2_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "f3b49c05b4e051e82f79e62d3cea06965cc7b4108cf798c6290bf69eacdf4164"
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
