# typed: false
# frozen_string_literal: true

require_relative "../lib/cage_github_private_release_download_strategy"

class Cage < Formula
  desc "Isolated tool & runner jail backed by wheel leases and approvals"
  homepage "https://github.com/gstos/cage"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.2.0/cage_0.2.0_darwin_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "b033d1fdcf6c277baec374e8999125170d9ec8986936dab5180d4da68e93db9f"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.2.0/cage_0.2.0_darwin_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "b9dac608a3452e1c8b13fdfc00ec55a8b3e33b05b208240fc482575477c3b3ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/cage/releases/download/v0.2.0/cage_0.2.0_linux_arm64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "3f05c25b615a1ce8c0794a86e2654018d42e72fc327141a95d7c87e6a380e498"
    end

    on_intel do
      url "https://github.com/gstos/cage/releases/download/v0.2.0/cage_0.2.0_linux_amd64.tar.gz",
          using: CageGitHubPrivateReleaseDownloadStrategy
      sha256 "ca17651fe47354db72fcecbfc1ea618ad1153da7b05536ce98320a85af7c5316"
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
