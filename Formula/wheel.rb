# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.2.1/wheel_0.2.1_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "d94c8c2d1c6c0d6d0d48bd3900f090d1d8fa574c0276d0c4bd3114f983b10cf8"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.2.1/wheel_0.2.1_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "755be45c3b9a700db856b25e1e9f711bd4c7fb011848f5cb7db8949e3290b0e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.2.1/wheel_0.2.1_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "63cda30f0d9985c728102fa9109c4db0108e181ea00bf9cde92b3a59d2fe1112"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.2.1/wheel_0.2.1_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "13c56e669a637c23da0e9c32121284564e758d1f963af735c0222927efba6da3"
    end
  end

  def install
    bin.install "wheel"
    generate_completions_from_executable(bin/"wheel", "completion")
  end

  service do
    run [opt_bin/"wheel", "serve"]
    keep_alive true
    working_dir HOMEBREW_PREFIX
    log_path var/"log/wheel.log"
    error_log_path var/"log/wheel.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wheel --version")
  end
end
