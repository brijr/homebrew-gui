cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.48"
  sha256 arm:   "97ca2b39100206de17402ade6870f18a9e1ddaf9a58849deb0db5f82f73b4a45",
         intel: "96bdc87706efa2baf50d162d5f67507b0cdfc865f9d410bbbfcc4230cfed5e72"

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
