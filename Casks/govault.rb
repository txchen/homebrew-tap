cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.12"
  sha256 arm:   "b5c97cacb6b358f7b1654904d08eb7ec5975ab8d526352e6bc5d3087089566e9",
         intel: "f7d202606f5b689c111bff3cbbf5fe878f529daa2d27135fcfae86876ff6d159"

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
