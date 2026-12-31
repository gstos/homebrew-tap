# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel-rex_0.6.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "1c79fe41570c365826184de5a805302afb1e15dcb37e677d38b0afe8bae82f5f"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel-rex_0.6.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "b92112e4f05692d759ebdbfabc17e7517f90c033fa3baf66fe094cca75ac0811"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel-rex_0.6.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "9653f9eca540393882c23230204de60a9aad6b5ea05c41a374ce0a2a2986255f"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel-rex_0.6.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "6d8f52d8cc407948b7e90a0ea7a639514279da9477a86e08f1843f981ef492b2"
    end
  end

  def install
    bin.install "wheel-rex"
  end

  def caveats
    <<~EOS
      Enable this wheel plugin after installing wheel:
        wheel plugins enable rex
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wheel-rex --version")
  end
end
