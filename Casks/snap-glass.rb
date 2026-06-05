cask "snap-glass" do
  version "0.1.0"
  sha256 "7d66fa82ad9b6f108167a8351efe362d523257ad3cfd3e771a58d6661624ac74"

  url "https://github.com/leros1337/snap-glass/releases/download/v#{version}/SnapGlass-#{version}.dmg"
  name "SnapGlass"
  desc "Dock and app shortcuts for macOS"
  homepage "https://github.com/leros1337/snap-glass"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "SnapGlass.app"

  zap trash: [
    "~/Library/Application Support/SnapGlass",
    "~/Library/Preferences/dev.local.SnapGlass.plist",
  ]
end

