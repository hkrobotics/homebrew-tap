cask "droidbar" do
  version "0.4.1"
  sha256 "455a8372a2f33d5d831f749d05bdc566328fd4ea95b96d94b87802f64a77c37d"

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
