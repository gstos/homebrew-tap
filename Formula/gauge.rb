# typed: false
# frozen_string_literal: true

require_relative "../lib/gauge_github_private_release_download_strategy"

class Gauge < Formula
  desc "Fleet monitoring and control WebUI dashboard for the wheel ecosystem"
  homepage "https://github.com/gstos/gauge"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.2.1/gauge_0.2.1_darwin_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "f1aed8d1d67f4d1c1e102fd0ea8f86ee7e05c8ff1d48a583603cf1f5211f62e7"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.2.1/gauge_0.2.1_darwin_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "3fbd16d017e5f8c9cf0fbcf546871ab9121972fc57b32af54d0272f7ae407cc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/gauge/releases/download/v0.2.1/gauge_0.2.1_linux_arm64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "57abca0d24cf68fcafdee4a54ec41a8d55f05981ef4a9929e8eaa73b3a4c0642"
    end

    on_intel do
      url "https://github.com/gstos/gauge/releases/download/v0.2.1/gauge_0.2.1_linux_amd64.tar.gz",
          using: GaugeGitHubPrivateReleaseDownloadStrategy
      sha256 "0ae6a6c09a93da71a477822337ad04e0df5c7e0df78a3ecfbd4fd210d6941cb6"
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
