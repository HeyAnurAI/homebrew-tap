cask "anur" do
  version "0.1.124"
  sha256 "1d04c0e589efb7c472d8c14508518331c592665ee3260cccd6f291bb193db95c"

  url "https://apps.heyanur.ai/Anur-#{version}-arm64.dmg"
  name "Anur"
  desc "Map you think and get work done on with your own coding agent"
  homepage "https://heyanur.ai/"

  livecheck do
    url "https://apps.heyanur.ai/latest-mac.yml"
    strategy :electron_builder
  end

  # Anur updates itself; brew upgrade leaves it alone unless given --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Anur.app"

  zap trash: [
    "~/Library/Application Support/Anur Desktop",
    "~/Library/Caches/@anurdesktop-updater",
    "~/Library/Caches/ai.heyanur.anur-desktop",
    "~/Library/Caches/ai.heyanur.anur-desktop.helper",
    "~/Library/Caches/ai.heyanur.anur-desktop.ShipIt",
    "~/Library/HTTPStorages/ai.heyanur.anur-desktop",
    "~/Library/Logs/Anur",
    "~/Library/Preferences/ai.heyanur.anur-desktop.plist",
    "~/Library/Saved Application State/ai.heyanur.anur-desktop.savedState",
  ]
end
