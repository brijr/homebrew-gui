cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.49"
  sha256 arm:   "54fbe76d08e5e811b183d73760e34fdc85a8939e9df9bf04b58f167a090db9d3",
         intel: "d60e1c20d35040116c40c0300365faf0c0338c90e52a0a23b8bbb41cc6284ca4"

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
