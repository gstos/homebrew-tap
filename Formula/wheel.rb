# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel_0.5.5_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "e2c9d10ec113ec98166818bc809cd69630c86e7940e68330290374c15938924a"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel_0.5.5_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "173c1b6c6a9f9004bb4e62b435198a1582df90a2dee00ca8b743060a8b6418e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel_0.5.5_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3ebfa6df60debdb107f2a240c7613ae5ffb886b4f4b7dd625a206660529bc35c"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.5/wheel_0.5.5_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "8923a52edc8aab7e51b8070989bca16c5221dd4d24b32dcbcfc2b46d4232a72b"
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
