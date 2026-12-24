# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel-rex_0.5.1_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "39ccef12303dd3929df3fdbae6b54b8caacbaf6214b96d98376bee46e5546dcc"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel-rex_0.5.1_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "57eb25383e85711c09fdce6311732e735900697984c176e54630966f49a35229"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel-rex_0.5.1_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "00c351a137297497c79f50b98418f0cd4e459bbe0a1f341c8af98866902c745d"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel-rex_0.5.1_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "c6112872f268a29847f691732aa2a1c24091c449787b29175ac0dced6ae95043"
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
