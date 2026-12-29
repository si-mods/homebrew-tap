cask "myvnc" do
  version "1.0.1"
  sha256 "d9505ed531852a5ab923a9e5e75b24ff7cc0e0ece1a812c6b95c77e062ce44c5"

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
