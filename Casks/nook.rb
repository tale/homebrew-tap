cask "nook" do
  version "0.2.0"
  sha256 "334742f64a5645437c038891ab5b5b7deef17b27c21b08d96175a4ba71e7aeb8"

  url "https://github.com/tale/nook/releases/download/v0.2.0/nook-v0.2.0-aarch64-macos.zip"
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
