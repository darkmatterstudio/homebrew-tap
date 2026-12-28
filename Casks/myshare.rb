cask "myshare" do
  version "0.1.0,46"
  sha256 "7d47a8c18f24c3047a803357ba2d1e435d402c0fc2d61cb1d2a54b4a4be0956b"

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
