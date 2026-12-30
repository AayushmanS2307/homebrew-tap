cask "swifttor-appkit" do
  version "1.0.0"
  sha256 "d9e25d19a7edf8e06c487312cbeb22afeb0bc81ddbaf180ed414d5a6ae4196d7"

  url "https://github.com/AayushmanS2307/SwiftTor/releases/download/v#{version}/SwiftTor-AppKit-v#{version}.dmg"
  name "SwiftTor (AppKit)"
  desc "Native Apple Silicon BitTorrent client in pure AppKit (zero SwiftUI linkage)"
  homepage "https://github.com/AayushmanS2307/SwiftTor"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "swifttor"
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "SwiftTor.app"

  zap trash: [
    "~/Library/Application Support/SwiftTor",
    "~/Library/Preferences/com.swifttor.appkit.plist",
    "~/Library/Saved Application State/com.swifttor.appkit.savedState",
  ]

  caveats <<~EOS
    SwiftTor (AppKit) is currently ad-hoc signed (not Apple Developer ID notarized).
    If macOS Gatekeeper warns on first launch, clear the quarantine attribute:
      xattr -cr /Applications/SwiftTor.app

    This is a single pure AppKit binary targeting macOS 15+ (identical features and
    themes on macOS 15 and macOS 26+, solid themed surfaces, zero Liquid Glass,
    and zero SwiftUI/Charts framework linkage).

    For the SwiftUI variant (with macOS 26 Liquid Glass and .appex scaffolds), run:
      brew install --cask swifttor

    Optional tools: install `sevenzip` / `unrar` for .7z/.rar auto-extraction, or
    `tor` / `i2pd` for .onion/.i2p proxy routing.
  EOS
end
