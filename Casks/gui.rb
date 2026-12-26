cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.56"
  sha256 arm:   "f7fae972f599dee0097806cf90b76dd626699c92aeebcebec750efc43c7ea8e3",
         intel: "3db16e83757607c930de624f561af608405a07a74ab4992e322110d8ba95c060"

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
