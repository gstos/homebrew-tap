# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel_0.5.2_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "2bc4cd207f154004844883bd4a04dffeec41b41c0bff77d00d395944b9c8420c"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel_0.5.2_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "0174298295da74cf43eafcf5e71c3d958d947ef8a848c32b11e34533b31b76f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel_0.5.2_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "7644cef69ea82a1f1d47c3788ad52b926c8ac8f77acf7e5d6a066e65fdea3e3f"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.5.2/wheel_0.5.2_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "8bcc3025599f906a3a198d5a6af6c49f857257d72aea1fb17013d73f4993b211"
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
