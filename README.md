# Homebrew Tap for Deskie

Official Homebrew tap for [Deskie](https://github.com/gstos/deskie) — split-binary pure-Go remote desktop over LAN/Tailscale SSH with native macOS/Linux viewers and an agent-operated `--json` CLI.

## Add the Tap

```sh
brew tap gstos/tap
```

## Install CLI & Server (macOS and Linux)

```sh
brew install gstos/tap/deskie
```

Installs onto your `PATH`:
- `deskie` — unified CLI dispatcher
- `deskie-client` — client daemon, dashboard (`deskie ui`), sideband tools (`cp`, `clipboard`), and headless agent commands
- `deskie-server` — remote host daemon (`serve`, `setup`, `doctor`, `shares`, `grant`, `revoke`)
- `deskie-rdp-viewer` — native IronRDP viewer (`darwin/arm64` and `linux/amd64`)
- `deskie-auth` and `deskie-tray` *(Linux only)*

## Install macOS Menu Bar App (`Deskie.app`)

```sh
brew install --cask gstos/tap/deskie
```

Installs **`Deskie.app`** into `/Applications/Deskie.app` (Apple Silicon, macOS 14+ Sonoma or newer).

> **Gatekeeper note:** `Deskie.app` is currently ad-hoc signed and not yet notarized. If macOS blocks first launch, allow it in System Settings → Privacy & Security ("Open Anyway"), or run:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Deskie.app
> ```
> *(Current Homebrew no longer accepts `--no-quarantine`.)*

## Installing Both CLI and GUI

You can install both the Formula (`brew install deskie`) and Cask (`brew install --cask deskie`) on the same Mac:
- The Formula puts CLI binaries on `PATH` (e.g. `/opt/homebrew/bin/deskie`).
- The Cask puts a self-contained copy inside `/Applications/Deskie.app/Contents/MacOS/`, so Homebrew has zero `PATH` conflicts.
- Both talk to the same local client daemon socket, `peers.json`, and config directory (`~/Library/Application Support/deskie/`).

## Private Release Note

While `gstos/deskie` is private, export a GitHub token before running `brew install` or `brew upgrade`:

```sh
export HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)"
```

Once `gstos/deskie` releases become public, the tap falls back automatically to unauthenticated downloads and no token is needed.

## Upgrade & Uninstall

```sh
# Upgrade
brew update
brew upgrade deskie
brew upgrade --cask deskie

# Uninstall (preserves ~/.config/deskie / ~/Library/Application Support/deskie keys and peers)
brew uninstall deskie
brew uninstall --cask deskie
```

---

`Formula/deskie.rb`, `Casks/deskie.rb`, and `lib/deskie_github_private_release_download_strategy.rb` are automatically updated on tagged `v*` releases of `gstos/deskie`.
