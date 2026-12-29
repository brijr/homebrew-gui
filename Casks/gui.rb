cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.59"
  sha256 arm:   "7b9791a87a905100250fd4f35db21e78783a425b4d5a12c36ed2833ec259df63",
         intel: "268f0965c30a3ffcc540ca4d4bb676fc2b2cc8a216ac893d1a4d835600f20d1e"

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
