cask "united-bar" do
  version "{{version}}"
  sha256 "{{sha256 united-bar-{{tag}}-aarch64-macos.zip}}"

  url "https://github.com/tale/united-bar/releases/download/{{tag}}/united-bar-{{tag}}-aarch64-macos.zip"
  name "United Bar"
  desc "Menu bar app that tracks the United flight you are on"
  homepage "https://github.com/tale/united-bar"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "United Bar.app"

  uninstall quit: "me.tale.UnitedBar"

  zap trash: [
    "~/Library/Caches/me.tale.UnitedBar",
    "~/Library/HTTPStorages/me.tale.UnitedBar",
    "~/Library/Preferences/me.tale.UnitedBar.plist",
  ]
end
