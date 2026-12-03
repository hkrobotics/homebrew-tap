class RouterDash < Formula
  desc "Terminal dashboard for the home router"
  homepage "https://github.com/hkrobotics/homebrew-tap"
  url "https://github.com/hkrobotics/homebrew-tap/releases/download/router-dash-v0.3.0/router-dash-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "c57e428995d3a2ab2f6e45f44f62bad4e7e15548fe900bbb449a4ff9c78619b7"
  version "0.3.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "router-dash"
  end

  test do
    assert_match "router-dash 0.3.0", shell_output("#{bin}/router-dash --version")
  end
end
