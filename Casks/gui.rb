cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.57"
  sha256 arm:   "4da16f471a1910b7f0ce3bca1385fc73353cb3812731f7ea6012f87f1a079d46",
         intel: "63b1719ce3212fb7d45bdd354e2f8a69c8c75c843a500807bb188ea5144a198f"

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
