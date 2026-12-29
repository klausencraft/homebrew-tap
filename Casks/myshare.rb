cask "myshare" do
  version "0.1.0,51"
  sha256 "85cf68e2b999c85a485de7ff543b9358f3c2f052871b7e798dd265bc9783e51f"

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
