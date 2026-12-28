cask "flaktrak" do
  version "0.1.0,90"
  sha256 "107d0434c918e81646ba12b4b1569259f942a83052126f033a2a7905b486016b"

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
