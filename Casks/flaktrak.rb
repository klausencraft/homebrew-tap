cask "flaktrak" do
  version "0.1.0,139"
  sha256 "c1a55c39ed1d6110301ae0ea26d5a1467a20460e028f7b564ec547d7dbbc31f3"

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
