cask "myvnc" do
  version "1.0.0"
  sha256 "0c0c4cb13bbb6c432f8a92cfb8edd446c34772ff08aaa75d8428a67414a035cd"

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
