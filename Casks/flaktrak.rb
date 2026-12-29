cask "flaktrak" do
  version "0.1.0,125"
  sha256 "a04116169a321aac56bb820145d8fdf7fd3b7dbadfcf8d55b0f21e8781dd56d0"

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
