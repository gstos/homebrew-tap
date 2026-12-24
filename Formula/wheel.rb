# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel_0.5.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "788968e818072980d27ae2f9cdf5f6547911b0bc3c53b4979ad0b5e5cb6ebaf4"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel_0.5.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "ba4c5d818984fa5db9b003f94bf1e100a41cdbae2c813aae856a47cf6fc8b1a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel_0.5.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "abd48d6960edb20c47e16d6fa5efb9bd8a15d302c945b3350b5a41df7b6d9d45"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.0/wheel_0.5.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "79383caa4d52fc2a5cb666587412029be7e5fa4296f4ff0240ae585dab8b67cb"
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
