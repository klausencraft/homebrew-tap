cask "myshare" do
  version "0.1.0,56"
  sha256 "0a4131e81203073722a43617adf1d70adc4649ca8e25725f283b96c18881b314"

  url "https://github.com/klausencraft/homebrew-tap/releases/download/myshare-#{version.csv.first}-#{version.csv.second}/MyShare.zip"
  name "MyShare"
  desc "Shows folders of a NAS in Finder and mounts them as volumes"
  homepage "https://github.com/klausencraft/homebrew-tap"

  auto_updates true
  depends_on macos: :sequoia

  app "MyShare.app"

  uninstall quit: "app.myshare"

  zap trash: "~/Library/Preferences/app.myshare.plist"
end
