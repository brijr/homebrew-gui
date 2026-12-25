cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.53"
  sha256 arm:   "16c6f3577081622b8dbe2ab81cabb4365dbdd594efa61e2fe2ab64b238b7140c",
         intel: "fe2c4ce94af07e97f17d358143b7888ad8c215ee95d1a50742ae4836255bd600"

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
