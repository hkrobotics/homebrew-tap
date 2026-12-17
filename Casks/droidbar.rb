cask "droidbar" do
  version "0.1.3"
  sha256 "b424826216d96edd94838008fadf0016d8e57bc7bd6feb19c3d49f151069055d"

  url "https://github.com/hkrobotics/homebrew-tap/releases/download/droidbar-v#{version}/Droidbar-#{version}.zip"
  name "Droidbar"
  desc "Menu-bar app for connecting to and mirroring Android devices"
  homepage "https://github.com/hkrobotics/droidbar"

  depends_on formula: "scrcpy"
  depends_on macos: :sonoma

  app "Droidbar.app"

  zap trash: [
    "~/.config/droidbar",
    "~/Library/Logs/Droidbar",
    "~/Library/Preferences/com.hkumar.droidbar.plist",
  ]

  caveats <<~EOS
    It needs adb. If you do not have the Android SDK installed:
      brew install --cask android-platform-tools
  EOS
end
