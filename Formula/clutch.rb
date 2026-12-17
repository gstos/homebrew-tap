# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "A2A v1.0 Agent Dispatcher & Composable Template Engine"
  homepage "https://github.com/gstos/clutch"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.2.1/clutch-0.2.1-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "5878d666501810293ef8398dfde54b6c2eeda02a539f264e9a8faea36962c34d"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.2.1/clutch-0.2.1-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "152b93d637be6898bee4958f40427bfa164ac2aeb68c1a6754b3471776cdd789"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.2.1/clutch-0.2.1-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "ebc36a7aa6f59dc90f299bb8abcfb0813c03dcf8cdc751a703e2d29fcdcfb5d1"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.2.1/clutch-0.2.1-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "463146f4651b8dc3c9d3fadb6cf320222b647dbbf8c46d0f4f949e04e8020584"
    end
  end

  def install
    bin.install "clutch"
    generate_completions_from_executable(bin/"clutch", "completion")
  end

  def caveats
    <<~EOS
      Inside a project repository, scaffold starter templates and verify dependencies:
        clutch init --preset standard
        clutch doctor --fix

      Wire clutch MCP tools into interactive coding harnesses:
        clutch mcp install --harnesses all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clutch --version")
  end
end
