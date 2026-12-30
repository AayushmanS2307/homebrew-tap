# homebrew-tap

Official Homebrew tap for [SwiftTor](https://github.com/AayushmanS2307/SwiftTor) — native Apple Silicon (`arm64`, macOS 15+) BitTorrent client in pure Swift 6.

## Install

```bash
brew tap AayushmanS2307/tap

# On Homebrew 7+, trust the third-party tap before installing:
brew trust aayushmans2307/tap

# SwiftUI app (auto-selects macOS 15 build on Sequoia, macOS 26 Liquid Glass build on Tahoe+)
brew install --cask swifttor

# Pure AppKit app (single macOS 15+ binary, zero SwiftUI/Charts linkage, no Liquid Glass)
brew install --cask swifttor-appkit

# Headless CLI / daemon
brew install swifttor-cli
```

> **Note:** `swifttor` and `swifttor-appkit` both install `/Applications/SwiftTor.app` and conflict with each other.
> Release binaries are ad-hoc signed; if Gatekeeper warns on first launch, run:
> ```bash
> xattr -cr /Applications/SwiftTor.app
> ```

## License

MIT — see [LICENSE](LICENSE).
