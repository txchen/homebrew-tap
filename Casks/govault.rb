cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "cb4cea8eabb74c294cba43b51db9953624374a296807be5ed0cc5cdd1f21f01b",
         intel: "f7b9870fffb55652156c3e784fecce073ca20b336c9b14a9daf1d3f28ac3896c"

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
