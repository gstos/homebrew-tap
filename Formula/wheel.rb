# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.2.0/wheel_0.2.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "a7d589b7067b9182f6144832e3938cb78630688641983f5f3b51fc8d29f5342a"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.2.0/wheel_0.2.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "0d2db07a740b5d801ec6ed14eff26ca44b7222d97431a603ec9d3fd5e7a98e99"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.2.0/wheel_0.2.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3a3f6827363b89a7be7f6f455b0fcb3e1d3c6b1dc9afb3028c8558df6cf58053"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.2.0/wheel_0.2.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "b8b2bf42f8c4f2c69867c3753ccd140e35380689236dccb326b97c8400b67ff6"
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
