cask "droidbar" do
  version "0.2.1"
  sha256 "82f65e7d168b6aea8e98215d7aeb8cd2742d2e89d86f0fc317c401a7d801fc70"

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
