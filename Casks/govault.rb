cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.4"
  sha256 arm:   "04933f19eded0572cefacf8d1398dd6e2c8b1bf173b02b9aaf2171687a4549cd",
         intel: "f32ce7d7673d8047fd04dfb12b45ef34a4a0077558756323c218aa58b815146b"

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
