cask "snap-glass" do
  version "0.1.2"
  sha256 "a79cd0cda6ac7028d92c9372e83482d41a6c09a8d1f16856354e0d53801f4003"

  url "https://github.com/leros1337/snap-glass/releases/download/v#{version}/SnapGlass-#{version}.dmg"
  name "SnapGlass"
  desc "Dock and app shortcuts for macOS"
  homepage "https://github.com/leros1337/snap-glass"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "SnapGlass.app"

  zap trash: [
    "~/Library/Application Support/SnapGlass",
    "~/Library/Preferences/dev.local.SnapGlass.plist",
  ]
end
