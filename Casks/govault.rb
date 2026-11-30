cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "7aac6d3ab2db04957d98dbaac8fdec873d0dbae8dc132498675fa5fcddb87743",
         intel: "70cb413cfc583359de0e8748d2239b008a69e4e3b1e49211e8848a6fa90facfd"

  url "https://github.com/txchen/govault/releases/download/v#{version}/govault-#{version}-macos-#{arch}.dmg"
  name "GoVault"
  desc "Native desktop client for self-hosted Vaultwarden servers"
  homepage "https://github.com/txchen/govault"

  auto_updates true
  depends_on macos: :ventura

  app "GoVault.app"
  binary "#{appdir}/GoVault.app/Contents/MacOS/gv"

  zap trash: [
    "~/Library/Application Support/dev.txchen.govault",
    "~/Library/Application Support/GoVault",
    "~/Library/Caches/dev.txchen.govault",
    "~/Library/Caches/GoVault",
    "~/Library/Preferences/dev.txchen.govault.plist",
    "~/Library/Saved Application State/dev.txchen.govault.savedState",
  ]
end
