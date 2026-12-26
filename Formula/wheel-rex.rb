# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel-rex_0.5.4_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "243a9adc9d5373e66528acf24e5cc533f73f72d349358ac7a0cff6b862706923"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel-rex_0.5.4_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "480e1797f83fa0606319519efcd93e765d2d4b1aa14853d7fcf7d9660d4ff789"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel-rex_0.5.4_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "0995654288eaf2ec4c7cd579907228221652fa7c656f63a2688d9d704455c871"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel-rex_0.5.4_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "f66084f11c2b5956d7b9c33af38a86b204c2c5943c2ce387c8428fa41f953de8"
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
