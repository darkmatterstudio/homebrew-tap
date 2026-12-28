cask "myshare" do
  version "0.1.0,43"
  sha256 "a744b1f012f7ed380b0d53cd949d89bc1bdaa1870ce9c2a093048e2cceb5484d"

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
