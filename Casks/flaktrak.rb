cask "flaktrak" do
  version "0.1.0,84"
  sha256 "41c7cd0a6d11ce1c6df29f8d57cfc5dd3760636cdce76403656b21d15523dda0"

  url "https://github.com/darkmatterstudio/homebrew-tap/releases/download/flaktrak-#{version.csv.first}-#{version.csv.second}/FlakTrak.zip"
  name "FlakTrak"
  desc "Plays the music of a Jellyfin server or a NAS"
  homepage "https://github.com/darkmatterstudio/homebrew-tap"

  auto_updates true
  depends_on macos: :monterey

  app "FlakTrak.app"

  uninstall quit: "app.flaktrak"

  zap trash: [
    "~/Library/Application Support/app.flaktrak",
    "~/Library/Caches/app.flaktrak",
    "~/Library/HTTPStorages/app.flaktrak",
    "~/Library/Preferences/app.flaktrak.plist",
  ]
end
