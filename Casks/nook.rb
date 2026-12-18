cask "nook" do
  version "0.1.0"
  sha256 "c2f582672972505366ec6ded27c30d2fc130f72e240c8d8b71bc5ef88b5a1052"

  url "https://github.com/tale/nook/releases/download/v0.1.0/nook-v0.1.0-aarch64-macos.zip"
  name "Nook"
  desc "Minimal BSP tiling window manager"
  homepage "https://github.com/tale/nook"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nook.app"

  uninstall quit: "me.tale.nook"

  zap trash: [
    "~/Library/Caches/nook.lock",
    "~/Library/Logs/nook.log",
    "~/Library/Preferences/me.tale.nook.plist",
  ]
end
