cask "droidbar" do
  version "0.2.0"
  sha256 "061f33d391aaeb0abda96b483a27fa82ceba1562123a144efdc0282b2fbc8c72"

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
