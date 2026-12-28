# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class WheelRex < Formula
  desc "Rex terminal multiplexer companion plugin for wheel"
  homepage "https://github.com/gstos/wheel"
  version "0.5.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.6/wheel-rex_0.5.6_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "01c99f936c4580c68aa04fe3f9e6e788a25c0eef74b75dde82c021945d57b32f"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.6/wheel-rex_0.5.6_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "e6238fb7fb67fe7e0b4368fa3326321780261ade45997a91b306418d7675c9b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.6/wheel-rex_0.5.6_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "2101080c77cac16a7d99ae8e3210af1834bd2b8025c20b6583dc197cca967abd"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.6/wheel-rex_0.5.6_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "b34546df2247b14efb2f770dbab0783ba566f104764ec6ce1714f295d716e1b8"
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
