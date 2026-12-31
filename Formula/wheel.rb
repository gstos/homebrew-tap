# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel_0.6.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "a82bd29124d6e4e3660dce2f2e52463c909397ecf57be83017fc8963ebbfaf0e"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel_0.6.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "d624f0b549ccc4615b8f51633bc28ebfc64877cbb18102e89d2d430911588cd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel_0.6.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "705e50e1101dfaecbe5dfa56b4d55163f1abe2dcdaa3e158bc0cdc8c3564346a"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.6.0/wheel_0.6.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "8072bf1c16723680142648a9957bb32294a462caf95b714721e196ba94b7cffc"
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
