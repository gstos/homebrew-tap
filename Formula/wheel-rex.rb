# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel-rex_0.5.5_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "5110385a442dbe527b6351047e61510009752ab42735a6b7eaae254d671f946c"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel-rex_0.5.5_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "44c7957a3714141705fac33eecfa7df5876737850685a3fa0866612c6fc454a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel-rex_0.5.5_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "b8d3eddb3f5a9ad4ae5180da7afd6784ee3c8be50067c6df4aed5a3f01d68285"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel-rex_0.5.5_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "fa02e9974bfb53ce91f1bf034103cbed2e912e3999f3538427d39973447911a3"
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
