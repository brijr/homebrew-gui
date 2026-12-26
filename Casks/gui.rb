cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.55"
  sha256 arm:   "a4251f8534f0718769d93ddcb7c70b629f434b078e1f5ce1f702c29a67f884a6",
         intel: "695cbe3d2020f8e45f42c54983df01d40877c97d3c3d905d639add63cfcdb8a4"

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
