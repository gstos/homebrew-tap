# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel-rex_0.5.3_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3518d6e8874ffb3284ec80f1b181729f20a708f612aad418e42f1076c1b6b509"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel-rex_0.5.3_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3c9c677127eac63aa013ac0015367ba0a491b7fe2a67f601319d02d335a99985"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel-rex_0.5.3_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "ba7eb2dfcfcd2fcf2fb3e8044bd8daccd25c87e3d09f8fbed9e2360163f06261"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel-rex_0.5.3_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "ee355708a3019b5dc6af8ac2c6a3f5527a2f65c0924daf50b43f45440b2b9ec2"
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
