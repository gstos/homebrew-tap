# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.3/cage_0.3.3_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "2d416c972796d91449363cec8b9dedff61e2d245c6651af520d4873da8395571"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.3/cage_0.3.3_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "53da13645b281902d54fc321a7cb00c90c7e75481b17707213b7c350f007ee26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.3.3/cage_0.3.3_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "8e21bcfddc071b0e75594122a287ba5b21ac8657f9697e736d3bdf347ba6a1d4"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.3.3/cage_0.3.3_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "bd412ce21491a70ff47f748e49b800a29efd21df300698d6be40d5f603901932"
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
