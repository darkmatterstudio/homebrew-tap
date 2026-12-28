cask "flaktrak" do
  version "0.1.0,89"
  sha256 "0f8cd4dedd6703ced5c51a0429d5cf3094cc899a09e08278c4b88971861d4879"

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
