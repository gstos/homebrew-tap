# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.1.0/cage_0.1.0_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "ea7cf36107284dd33e209be9865fe143c1cc75efeb7dfd26bab21120215f0a1b"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.1.0/cage_0.1.0_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "3b20622cb74bba955a35a35ea5ee5046bc11d615555d7e179c6b7c5e670919c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.1.0/cage_0.1.0_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "6a52e5908b222aaa7e94bfd087e0132bf9b2c153eee779e5fc5f302b55428ab5"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.1.0/cage_0.1.0_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "0368e48b3d0aa6077d6061ec724ce62bea4345cd228b2a0eeef37458f21baaa0"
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
