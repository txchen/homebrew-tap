cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.7.3"
  sha256 arm:   "d96adf1ae3f1398c552a07980ed51e6d7b6928a7bcf8c795b208ee5ecc3b252f",
         intel: "ddc8af30d228e5da1f2b32b48c592d2642cb1a4ecd1c1c0e79ceba5f86c1cd50"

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
