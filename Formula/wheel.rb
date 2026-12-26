# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel_0.5.3_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "d820679f143cc3f891c7af69ea2fc0ebca46303ee52e8cd49999a8bc881425f7"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel_0.5.3_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "31ca81f71857a6ef0c376775369d0fb5a825b99df29af74fe93efea84d94d78a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel_0.5.3_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "097b395b0467b535acfac312a267a01e74be9a8872aa9a2acbca6b351abe0b4f"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.3/wheel_0.5.3_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "3776df69566ad9e925055e6acfd69239bd9af61523f1c036c7ff2224c938ae87"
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
