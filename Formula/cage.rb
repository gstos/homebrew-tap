# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.0/cage_0.3.0_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "8736393153f92cb7515a22028622fb36fb4fa1fbba268e5e5be2731995b7eec6"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.0/cage_0.3.0_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "9dd22f83af9ab6a63237812d109be336ba189aa79475bbf220be2ad490952a6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.0/cage_0.3.0_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "909a7f497a00e7292461203a122b131baa7a010cf77ad45958056876dfc8084b"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.0/cage_0.3.0_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "733631039650126f75cc76e0bccfd359becd1769f3dd666f44cd1c3d3a03b7ac"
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
