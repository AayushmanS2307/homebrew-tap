class SwifttorCli < Formula
  desc "Headless CLI and daemon for SwiftTor BitTorrent engine"
  homepage "https://github.com/AayushmanS2307/SwiftTor"
  url "https://github.com/AayushmanS2307/SwiftTor/releases/download/v1.0.0/swifttor-cli-v1.0.0-macos-arm64.tar.gz"
  sha256 "fa092ddf15f1a93495fa162689a13d38e449fc5b9b9a267c7e387b2b6e8c51eb"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "swifttor-cli"
  end

  def caveats
    <<~EOS
      Pass your REST API Bearer token via environment variable instead of CLI args:
        SWIFTTOR_REST_TOKEN="your-strong-token" swifttor-cli daemon

      When exposing the daemon on LAN (0.0.0.0), always configure a strong Bearer
      token and prefer TLS (.p12) or a private mesh such as Tailscale.

      This binary is Apple Silicon (arm64) only and ad-hoc signed.
    EOS
  end

  test do
    output = shell_output("#{bin}/swifttor-cli --help")
    assert_match "swifttor-cli", output
  end
end
