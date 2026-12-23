cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.50"
  sha256 arm:   "28fb53d62cb7f1dbb85e9c50ff672f98f4502d56d74d330cab92416b7bab7422",
         intel: "57ac0d9e08273a827b0bc34a6e0deded1885c7490ce9e104bef311a8b119ff23"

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
