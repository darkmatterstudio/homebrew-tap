cask "myshare" do
  version "0.1.0,42"
  sha256 "10baef1d5b3a7ebaba73c4eb6024fd6b1d27c5fdc3cd0b33b78714886a8bb253"

  url "https://github.com/darkmatterstudio/homebrew-tap/releases/download/myshare-#{version.csv.first}-#{version.csv.second}/MyShare.zip"
  name "MyShare"
  desc "Shows folders of a NAS in Finder and mounts them as volumes"
  homepage "https://github.com/darkmatterstudio/homebrew-tap"

  auto_updates true
  depends_on macos: :sequoia

  app "MyShare.app"

  uninstall quit: "app.myshare"

  zap trash: "~/Library/Preferences/app.myshare.plist"
end
