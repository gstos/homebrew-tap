# typed: false
# frozen_string_literal: true

require_relative "../lib/gauge_github_private_release_download_strategy"

class Gauge < Formula
  desc "Fleet monitoring and control WebUI dashboard for the wheel ecosystem"
  homepage "https://github.com/gstos/gauge"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.2.0/gauge_0.2.0_darwin_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "9f6c566ec9720a1c56ee1d28e71690400100e4c4ef8b2c294be7fe462232c829"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.2.0/gauge_0.2.0_darwin_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "cb50f5e59dbe291a5f2f43a5b197f75ad9765c17af8305f21b4c9892f9d0d19e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.2.0/gauge_0.2.0_linux_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "a06998925f08493872cdda49d352497d3280657a5217bed0c2708aaf25cb1879"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.2.0/gauge_0.2.0_linux_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "e1127d3ad60e12ccea69b40175559d9e1989c2ee4e618f72ab2cf64baed0104e"
    end
  end

  def install
    bin.install "gauge"
    bin.install_symlink "gauge" => "wheel-gauge"
    generate_completions_from_executable(bin/"gauge", "completion")
  end

  def caveats
    <<~EOS
      Bootstrap ~/.config/gauge/config.toml and verify wheel connectivity:
        gauge setup
        gauge doctor

      Run as a standalone dashboard or manage as a wheel plugin service:
        gauge serve
        wheel plugins enable gauge
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gauge --version")
  end
end
