cask "united-bar" do
  version "1.0.0"
  sha256 "f3c8e59f00b75e741de5f32309413ca25bc481ae7be4c62b9d485053445af661"

  url "https://github.com/tale/united-bar/releases/download/v1.0.0/united-bar-v1.0.0-aarch64-macos.zip"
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
