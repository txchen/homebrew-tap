cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.3"
  sha256 arm:   "453728c08069c3bfe3ce891caf72a6fb391bfa355dbbd0cf87ed62bb39bf927f",
         intel: "e428bef35c794b92aadd5429dbf30c9976c58318868da4b8c822f0c9955c0545"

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
