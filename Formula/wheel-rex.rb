# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel-rex_0.5.2_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "36eecf60a7a3d206fe26a4382d6e98aa44cf9b8189ddc622cc34b43fbd46fe10"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel-rex_0.5.2_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "7ddf0e3fd95e30f12fc378b103d0ed14b2551f7b47c907d0fa0636436aae8c86"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel-rex_0.5.2_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "41bed289fc009956d12c1318c9de9cb1c7d9a86e8ad5770152c20235b6e3b6c7"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel-rex_0.5.2_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "eb69c3d78c9633db8e631e3d78dd71a85c62d5260fcdc6ed540d7fdd5926d874"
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
