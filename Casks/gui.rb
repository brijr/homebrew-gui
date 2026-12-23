cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.51"
  sha256 arm:   "9a6ac3e248b8f897c8bae0020ad93b4bd0db891632a8527b5cbdd47c9061cf3d",
         intel: "a8e9c0b7a6d1bb4b88df5c613864dd013d0b6276cdac73a0c5a8196aad75fd5a"

  url "https://usegui.com/releases/Gui-#{version}-#{arch}.dmg"
  name "Gui"
  desc "Design real interfaces with AI coding agents"
  homepage "https://usegui.com/"

  livecheck do
    url "https://usegui.com/releases/alpha-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Gui.app"

  zap trash: [
    "~/Library/Application Support/Gui",
    "~/Library/Caches/dev.gui.app",
    "~/Library/Caches/dev.gui.app.ShipIt",
    "~/Library/HTTPStorages/dev.gui.app",
    "~/Library/Logs/Gui",
    "~/Library/Preferences/dev.gui.app.plist",
    "~/Library/Saved Application State/dev.gui.app.savedState",
  ]
end
