# typed: false
# frozen_string_literal: true

require_relative "../lib/gauge_github_private_release_download_strategy"

class Gauge < Formula
  desc "Fleet monitoring and control WebUI dashboard for the wheel ecosystem"
  homepage "https://github.com/gstos/gauge"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.1.0/gauge_0.1.0_darwin_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "6645bedf86efaa84bddcf2c80c081ed388134f6e1bc01bb5e1f705cae6a15fb3"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.1.0/gauge_0.1.0_darwin_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "7de8263f06879feea9f7961c2474574c60c27505bba1c051df12f7cd3369859a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.1.0/gauge_0.1.0_linux_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "4420321f0a9bef68fdd6b904d8cb6e06998693be38f5696f42b487e270472c25"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.1.0/gauge_0.1.0_linux_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "20215561efff6d7eb9cd91d6a8d4ea94eb7c8dd5b6fead359eb8daae2b94f4be"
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
