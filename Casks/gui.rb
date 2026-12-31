cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.61"
  sha256 arm:   "a70ec6949a24c1958c0b16a650ee3e536d1f97db2a1989010042fbc2e16e50fe",
         intel: "e6a83ad745c60663780b17e3aae7347c3d92d289e6f447eb53c52ac0b1623a24"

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
