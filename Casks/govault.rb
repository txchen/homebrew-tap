cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.9.10"
  sha256 arm:   "36aedff298764cc0b6b74cd45b1358efbbd47fcf4dda1cf1ae94a6c79116daad",
         intel: "31258feb46d1cd46bac7f377495a6305b0399d79a359d4b766e9123215b1b711"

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
