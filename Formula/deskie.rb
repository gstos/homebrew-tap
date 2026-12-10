# typed: false
# frozen_string_literal: true

require_relative "../lib/deskie_github_private_release_download_strategy"

class Deskie < Formula
  desc "Cross-platform, split-binary remote desktop over SSH and Tailscale"
  homepage "https://github.com/gstos/deskie"
  version "0.1.0-rc2"

  on_macos do
    on_arm do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc2/deskie-0.1.0-rc2-darwin-arm64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "612b71797cd122baafe952e476dd67a4291342c91ca88d9dcc13453cc4fd5daf"
    end

    on_intel do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc2/deskie-0.1.0-rc2-darwin-amd64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "2bcc737e2e3c393d57b7d63ced19f2fef94bb7ba7465dda20d3d68c576e50165"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc2/deskie-0.1.0-rc2-linux-amd64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "fc94032552d9ac86632417d156b3acbc21496e0a81ae59caad8fc7ce8417a2a2"
    end

    on_arm do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc2/deskie-0.1.0-rc2-linux-arm64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "d940507aeec30a97b899092c0d9d9fa16333329e3b298a0470729abd0ca8001d"
    end
  end

  def install
    bin.install "deskie"
    bin.install "deskie-client"
    bin.install "deskie-server"
    bin.install "deskie-rdp-viewer" if File.exist?("deskie-rdp-viewer")
    if OS.linux?
      bin.install "deskie-auth" if File.exist?("deskie-auth")
      bin.install "deskie-tray" if File.exist?("deskie-tray")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deskie --version")
    assert_match version.to_s, shell_output("#{bin}/deskie-client --version")
    assert_match version.to_s, shell_output("#{bin}/deskie-server --version")
  end
end
