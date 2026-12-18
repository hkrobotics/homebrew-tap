cask "droidbar" do
  version "0.4.7"
  sha256 "8c7ec317d199ac7dfdc2d033bc01022f320366ff239a55304189a687cd766df7"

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
