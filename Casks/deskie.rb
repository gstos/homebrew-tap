# typed: false
# frozen_string_literal: true

require_relative "../lib/deskie_github_private_release_download_strategy"

cask "deskie" do
  arch arm: "arm64"

  version "0.1.0-rc1"
  sha256 "20a830dea33e2670c81deea215bc849d862608d980cb3236a1367daf67cbf2a2"

  url "https://github.com/gstos/deskie/releases/download/v0.1.0-rc1/Deskie-0.1.0-rc1-darwin-arm64.app.zip",
      using: DeskieGitHubPrivateReleaseDownloadStrategy
  name "Deskie"
  desc "Cross-platform, split-binary remote desktop menubar companion"
  homepage "https://github.com/gstos/deskie"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Deskie.app"

  caveats <<~EOS
    Deskie.app is currently ad-hoc signed.
    If macOS Gatekeeper blocks first launch, allow it in
    System Settings > Privacy & Security ("Open Anyway"), or run:
      xattr -dr com.apple.quarantine /Applications/Deskie.app
  EOS

  zap trash: [
    "~/Library/Logs/Deskie",
  ]
end
