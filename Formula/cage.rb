# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.2.1/cage_0.2.1_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "deca33aee60ac4096a1b6b7b77f21542043156d05cef4a41c6a13be78624af42"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.2.1/cage_0.2.1_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "f252076318eb2896fe8df96cfa43ec31f4c9e7a03a189fe439e2c11c7e74105b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.2.1/cage_0.2.1_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "57c3c6a52552164842f428d05d90338bdc8dc6bee09856d3ada95b39c43b20c6"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.2.1/cage_0.2.1_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "c7ca7f5f378bd09227b2235319b08defa19051ae87caea054a593fe6294d2bce"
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
