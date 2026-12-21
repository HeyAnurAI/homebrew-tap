cask "anur" do
  version "0.1.159"
  sha256 "6d1f8627b18fbbb32159f87d3ee35764be4273630cf4b766ee74ae2a01781b17"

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
