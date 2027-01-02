cask "flaktrak" do
  version "0.1.0,136"
  sha256 "3b40973801041720549088875ac17e14ba1ffee4850636996aeb3cc60750e1ad"

  url "https://github.com/klausencraft/homebrew-tap/releases/download/flaktrak-#{version.csv.first}-#{version.csv.second}/FlakTrak.zip"
  name "FlakTrak"
  desc "Plays the music of a Jellyfin server or a NAS"
  homepage "https://github.com/klausencraft/homebrew-tap"

  auto_updates true
  depends_on macos: :ventura

  app "FlakTrak.app"

  uninstall quit: "app.flaktrak"

  zap trash: [
    "~/Library/Application Support/app.flaktrak",
    "~/Library/Caches/app.flaktrak",
    "~/Library/HTTPStorages/app.flaktrak",
    "~/Library/Preferences/app.flaktrak.plist",
  ]
end
