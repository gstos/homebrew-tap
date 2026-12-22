# frozen_string_literal: true

require_relative "../lib/wheel_github_private_release_download_strategy"

class Wheel < Formula
  desc "Fractal control plane and protocol-agnostic mediator for A2A, MCP, and hierarchical resources"
  homepage "https://github.com/gstos/wheel"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gstos/wheel/releases/download/v0.4.0/wheel_0.4.0_darwin_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "ec1dd11c6e94b88d2bf15a6cc288637ce030c71cd298fab2b9806f4987cca62b"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.4.0/wheel_0.4.0_darwin_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "d6553352cb28ae800234d746b04421b7ffdce86225cd4b1ba50b3397a70ef2aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gstos/wheel/releases/download/v0.4.0/wheel_0.4.0_linux_arm64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "4eeff115de0c9e88103126edbbcf95e9d66b36b6a3ce139690648757bbb7ce71"
    else
      url "https://github.com/gstos/wheel/releases/download/v0.4.0/wheel_0.4.0_linux_amd64.tar.gz",
          using: WheelGitHubPrivateReleaseDownloadStrategy
      sha256 "76b1ee1affdd6bf8ce5ec15a2fd834944bf5a203dff405c4dfc0ebfa3cccf7f6"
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
