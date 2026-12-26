# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel_0.5.4_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "b760d1949be13e80392259d6e32b6fb0c3ee96c9fc77cd0ed4e01aa6ce6730a2"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel_0.5.4_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3c542a9cd540ea89885dc72b70458cd2c588ece124d31122fb7edb2932f7860c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel_0.5.4_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "218c0e689a4a067382f2057e282c9515be1ac1abb5fe9c6c10969cd132bdabf1"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.4/wheel_0.5.4_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "567f2d89d9257a8082c35365770e1c2fd04fd2aed14c470acd6831e405022e6f"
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
