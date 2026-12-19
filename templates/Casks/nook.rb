cask "nook" do
  version "{{version}}"
  sha256 "{{sha256 nook-{{tag}}-aarch64-macos.zip}}"

  url "https://github.com/tale/nook/releases/download/{{tag}}/nook-{{tag}}-aarch64-macos.zip"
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
