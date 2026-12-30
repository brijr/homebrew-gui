cask "gui" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-alpha.60"
  sha256 arm:   "531c2fb24e43bea9412020ec492e0e7fd3056b1e0776c729f815f4af79bcc501",
         intel: "cfc85bb0a1e9122e8c5cdfaaa17aa63ab695415288e45af2e2d2ec75c121c0eb"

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
