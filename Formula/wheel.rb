# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel_0.5.1_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "24a278561d10dc57c37e71d5d19ed7b9113f9535627a2caada4c3248138e9789"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel_0.5.1_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3b55542cc12189292adef60232b810042280edf2334e1df28a249106c3701270"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel_0.5.1_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "40d188add8bb4eb2d72884a0af5af2fa05fda0287681b8b271b3a23f02d118a6"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.1/wheel_0.5.1_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "939cdcb896c2247073276145a7ad5537a6dcebc758aaf1fa00b149c94c27f9f3"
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
