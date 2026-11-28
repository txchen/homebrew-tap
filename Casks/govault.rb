cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "fda17ef857a5a0ddc9305de0df3a5a325d5a4f1af3932345f9720b0e1d8872d7",
         intel: "eca7833de14d73ff1c254b6315c53cb25e16fd630ecf4c2aebb43ac0b0b65545"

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
