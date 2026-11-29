cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "c881544ea1416c9288f907de3425c9fa2bab933e74efc7d43aac0d0c4a11dddb",
         intel: "a3ef843db0f59aa9bc1171379a390728f6d49785a58f4e7559d57d087e85d27e"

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
