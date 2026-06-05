cask "snap-glass" do
  version "0.1.1"
  sha256 "abc0f9fe2af85fc562d7a5ca729fb15bfc02907b60ffb48a3552a658ed3b19e5"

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
