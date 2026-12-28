cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.58"
  sha256 arm:   "ce2313eb39e84fd1f3850841a670bec706fad79979303ef65cc48c363492f4b4",
         intel: "a96ebc8d57ec8a9e68da4772419c88b61740ff81f322dc125a1ade3ce2ca5f41"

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
