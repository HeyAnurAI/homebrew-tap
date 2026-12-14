cask "anur" do
  version "0.1.137"
  sha256 "d2af26ce7355ac8d42d9d8f01f1c78cd79d5ae17361560d9ed206ed85d4561b2"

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
