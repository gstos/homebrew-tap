# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel-rex_0.5.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "091496abf729e2c25f0fda4bddb43d3f3a9b8943e2d0c1d21509216fb589548c"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel-rex_0.5.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "013ef3b70a03aa85e456f68f2c01bccd27da1ec6f7199949f21a00ca980f554c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel-rex_0.5.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "51ab3a2fc5f7b0963ac4d2b6304331c2ff0ad1a6c500dbc43b22ecf3d562bb5b"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel-rex_0.5.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "f7a1f0d05b8c4663eada567b272336d02b58c3efd4366fac027e52c6c94f920a"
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
