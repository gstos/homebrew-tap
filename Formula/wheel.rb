# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.3.0/wheel_0.3.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "5fe539219a13235c669b33fe644fb94c0bbb13c561ff8e4b5fd8837218792f73"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.3.0/wheel_0.3.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "d6b51489e4c0cd4d90bbe3c683ad41129b2edc0f3249a1b372d714b87a971811"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.3.0/wheel_0.3.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "e21684dc3a88b684636a443f21babeb5b1e20a9622961931a2fe7cba15eafb98"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.3.0/wheel_0.3.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "80381b144e418c30b1216c89084f9c86fe4f25f6546c3cfa184410434c48bf29"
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
