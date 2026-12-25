cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.54"
  sha256 arm:   "0dea51ad019cf8d800c91c98f847dabb2f159577d26054b8a3d54eded25c6996",
         intel: "82d4aacc8378b27bb35156dca86c76a146af1eeb097f65835ae6d8713834ba53"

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
