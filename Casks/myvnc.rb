cask "myvnc" do
  version "0.10.14"
  sha256 "40dcfdda8f01facf219a664b898d63526a971380454aa3e7e4d0627b5e6630d7"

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
