# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.1/cage_0.3.1_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "e073cb669c105b7bee5742859da26d9bc2a12dc773839a2b083a658674730faf"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.1/cage_0.3.1_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "211e6b0ec8c806168f5c16fecb0df54666a25644965cc1ed5d51826d1880bac3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.1/cage_0.3.1_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "be148c4fe4f466ba6afda24a4080d3f4e5e9653f13b5f799b6185eae036f2310"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.1/cage_0.3.1_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "6131cda7d2ba0b0a5898f72fd2aa76bbe24f13f0baf10ea8d47d02d9375447e6"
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
