# typed: false
# frozen_string_literal: true

require_relative "../lib/deskie_github_private_release_download_strategy"

class Deskie < Formula
  desc "Cross-platform, split-binary remote desktop over SSH and Tailscale"
  homepage "https://github.com/gstos/deskie"
  version "0.1.0-rc1"

  on_macos do
    on_arm do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc1/deskie-0.1.0-rc1-darwin-arm64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "e8f470a3a87c1182858f6525d3ed803db752e0135984537f9ec71ca3982cb476"
    end

    on_intel do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc1/deskie-0.1.0-rc1-darwin-amd64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "1b9c801e3df1a8453da968f39e6028bc758b2b369cec1e5daa08a4cc24eda79d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc1/deskie-0.1.0-rc1-linux-amd64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "1c272b678f5ef284f1899f391709cea30218b519aae1b1def93f9fef68022dcf"
    end

    on_arm do
      url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc1/deskie-0.1.0-rc1-linux-arm64.tar.gz",
          using: DeskieGitHubPrivateReleaseDownloadStrategy
      sha256 "e57ff06835778ca2852f57a764640d6bf65a7b488598e827266a9fc0eebc9271"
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
