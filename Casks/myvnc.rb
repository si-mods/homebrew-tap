cask "myvnc" do
  version "1.1.1"
  sha256 "d45d2d1c602c7c907076a8be86207bb49294d6d846d6d482ecc6c6dbf0969d7f"

  url "https://github.com/si-mods/MyVNC/releases/download/v#{version}/MyVNC-#{version}-arm64.dmg"
  name "MyVNC"
  desc "Native pure-Go VNC, ARD, RDP, and 120 Hz Mac Companion remote desktop client"
  homepage "https://github.com/si-mods/MyVNC"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MyVNC.app"

  zap trash: [
    "~/Library/Application Support/MyVNC",
    "~/Library/Caches/simods.myvnc",
    "~/Library/LaunchAgents/simods.myvnc.mac-host.plist",
    "~/Library/Preferences/simods.myvnc.plist",
  ]
end
