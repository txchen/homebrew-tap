cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.8"
  sha256 arm:   "f6f9f5ec4d8b1422d00f35ed3ba3af761027c8c8c9b29a5c712ec182ea1cf9cb",
         intel: "0fe8a4a49175d2dc7439c56dbf63cabc2fa2ff6e586461d0ee4099f57476ee24"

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
