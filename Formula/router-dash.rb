class RouterDash < Formula
  desc "Terminal dashboard for the home router"
  homepage "https://github.com/hkrobotics/homebrew-tap"
  url "https://github.com/hkrobotics/homebrew-tap/releases/download/router-dash-v0.4.1/router-dash-0.4.1-aarch64-apple-darwin.tar.gz"
  sha256 "d07a8416b5c2c3b7cded98f2d85d5d10fdb041e97c36f412591f15ee3899734c"
  version "0.4.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "router-dash"
  end

  test do
    assert_match "router-dash 0.4.1", shell_output("#{bin}/router-dash --version")
  end
end
