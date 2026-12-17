# typed: false
# frozen_string_literal: true

require_relative "../lib/clutch_github_private_release_download_strategy"

class Clutch < Formula
  desc "A2A v1.0 Agent Dispatcher & Composable Template Engine"
  homepage "https://github.com/gstos/clutch"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.2.0/clutch-0.2.0-darwin-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "12b4931ebeb9bee9052eb05995eccaa72541628a180cfd9eae7b3999c9d317f9"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.2.0/clutch-0.2.0-darwin-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "4766a4dc93d5e045202800bef6a9058626792590b97ab0fe7c52ab82abcc4762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gstos/clutch/releases/download/v0.2.0/clutch-0.2.0-linux-arm64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "a357a826d4e1704b15309469b8fa72eefa21d95eaf22bcf3f53e87f252dca2f7"
    end

    on_intel do
      url "https://github.com/gstos/clutch/releases/download/v0.2.0/clutch-0.2.0-linux-amd64.tar.gz",
          using: ClutchGitHubPrivateReleaseDownloadStrategy
      sha256 "34cd53beabc787fa2227a6de0f64da2d86b35b9a98f000aabb352bf99866f1a1"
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
