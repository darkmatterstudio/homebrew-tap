cask "myshare" do
  version "0.1.0,45"
  sha256 "a384fe4c3801a0ee864b02d0c73ec7e6a5ee35a265d3468e53c79d3da740ed9d"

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
