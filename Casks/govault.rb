cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.11"
  sha256 arm:   "e91fa20b04778b77212bf6ed1e64a7f150fb7ede054cb501ca10ba21a8063545",
         intel: "340572614ccab1758551066fb12d59d01021b8d8554d8bb108a1729f073a8e94"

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
