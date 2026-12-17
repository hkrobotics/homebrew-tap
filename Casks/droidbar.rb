cask "droidbar" do
  version "0.1.0"
  sha256 "4415b52acc605ec901b46e5021f381c20f163b4f449a0481d0f01479298cf7be"

  url "https://github.com/hkrobotics/homebrew-tap/releases/download/droidbar-v#{version}/Droidbar-#{version}.zip"
  name "Droidbar"
  desc "Menu-bar app for connecting to and mirroring Android devices"
  homepage "https://github.com/hkrobotics/homebrew-tap"

  depends_on formula: "scrcpy"
  depends_on macos: :sonoma

  app "Droidbar.app"

  zap trash: [
    "~/.config/droidbar",
    "~/Library/Logs/Droidbar",
    "~/Library/Preferences/com.hkumar.droidbar.plist",
  ]

  caveats <<~EOS
    Droidbar is not notarized, so macOS blocks its first launch. Open it once,
    then go to System Settings > Privacy & Security and click "Open Anyway".

    It needs adb. If you do not have the Android SDK installed:
      brew install --cask android-platform-tools
  EOS
end
