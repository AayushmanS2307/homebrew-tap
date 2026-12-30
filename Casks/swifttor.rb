cask "swifttor" do
  version "1.0.0"

  on_sequoia do
    sha256 "344280cda229e6dd8ca34e67361e541379d162d772a2ee4d1d213a3395fe7246"
    url "https://github.com/AayushmanS2307/SwiftTor/releases/download/v#{version}/SwiftTor-macOS15-v#{version}.dmg"
  end

  on_tahoe :or_newer do
    sha256 "f0807c6c26b07bed087e1ee6e585870c60d1ab4f8e0f14752203d1645906eaec"
    url "https://github.com/AayushmanS2307/SwiftTor/releases/download/v#{version}/SwiftTor-macOS26-v#{version}.dmg"
  end

  name "SwiftTor"
  desc "Native Apple Silicon BitTorrent client in pure Swift 6 (SwiftUI)"
  homepage "https://github.com/AayushmanS2307/SwiftTor"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "swifttor-appkit"
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "SwiftTor.app"

  zap trash: [
    "~/Library/Application Support/SwiftTor",
    "~/Library/Preferences/com.swifttor.app.macos15.plist",
    "~/Library/Preferences/com.swifttor.app.macos26.plist",
    "~/Library/Saved Application State/com.swifttor.app.macos15.savedState",
    "~/Library/Saved Application State/com.swifttor.app.macos26.savedState",
  ]

  caveats <<~EOS
    SwiftTor binaries are currently ad-hoc signed (not Apple Developer ID notarized).
    If macOS Gatekeeper warns on first launch, clear the quarantine attribute:
      xattr -cr /Applications/SwiftTor.app

    macOS 15 receives the SwiftUI macOS 15 build; macOS 26+ receives the SwiftUI
    macOS 26 build with customizable Liquid Glass (Settings -> Glass).

    For the pure AppKit variant (zero SwiftUI/Charts linkage, no Liquid Glass), run:
      brew install --cask swifttor-appkit

    Embedded extensions (Finder Sync, Quick Look, Share, Widgets) require a signed
    build with your own Apple Developer Team ID to activate system-wide.

    Optional tools: install `sevenzip` / `unrar` for .7z/.rar auto-extraction, or
    `tor` / `i2pd` for .onion/.i2p proxy routing.
  EOS
end
