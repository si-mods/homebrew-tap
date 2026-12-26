cask "myvnc" do
  version "0.10.12"
  sha256 "e58758ff7ee18229c7072e9575abfd25db1759dc793e6c14a661afd64cfbd9cd"

  url "https://github.com/si-mods/MyVNC/releases/download/v#{version}/MyVNC-#{version}-arm64.dmg"
  name "MyVNC"
  desc "Native pure-Go VNC, ARD, RDP, and 120 Hz Mac Companion remote desktop client"
  homepage "https://github.com/si-mods/MyVNC"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "MyVNC.app"

  zap trash: [
    "~/Library/Application Support/MyVNC",
    "~/Library/Caches/simods.myvnc",
    "~/Library/LaunchAgents/simods.myvnc.mac-host.plist",
    "~/Library/Preferences/simods.myvnc.plist",
  ]
end
