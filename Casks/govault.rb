cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.7.4"
  sha256 arm:   "1671a2deea06b864df95da6d654ecc3e4f4cf93820626660a3f3926470b0eb79",
         intel: "fa42201cd624362257fe6c5e0382b7a987aad4affd0cd15a2ade5cfe41d800b7"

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
