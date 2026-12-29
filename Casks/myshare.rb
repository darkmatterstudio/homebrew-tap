cask "myshare" do
  version "0.1.0,50"
  sha256 "a9fdef11bab348449ba0f79e0e4d2c7752bf4ba77949a7868fa233310a415d6f"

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
