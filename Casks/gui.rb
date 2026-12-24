cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.52"
  sha256 arm:   "8ab9c74e257aa715b0d3e8519b02bcc79e331b3ecf3361612f09b17a8019ab8d",
         intel: "7c20c3d03f1301d478d938f1da87b13a67c321846d5d9c3e4f16b1da4d85766a"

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
