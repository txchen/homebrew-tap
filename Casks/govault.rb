cask "govault" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "ca4360ea79bdda99a7ed6ddd999d34950859e90fb02152c4ae3f580c41195339",
         intel: "b3eef7de14cfb6ca8a117d0468aeed0d835fd5ba6b4330b2651b06cebb66e196"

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
