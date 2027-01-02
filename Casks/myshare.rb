cask "myshare" do
  version "0.1.0,57"
  sha256 "3f12b4ba7e287b2c4c009bc83be250eb0a624a301e4715c931a06679f6cbb83e"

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
