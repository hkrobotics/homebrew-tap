class RouterDash < Formula
  desc "Terminal dashboard for the home router"
  homepage "https://github.com/hkrobotics/homebrew-tap"
  url "https://github.com/hkrobotics/homebrew-tap/releases/download/router-dash-v0.3.1/router-dash-0.3.1-aarch64-apple-darwin.tar.gz"
  sha256 "d465ced95af3eb851406b0ea3cff3ea2179f07787bb6e304abe3ccf49901abe8"
  version "0.3.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "router-dash"
  end

  test do
    assert_match "router-dash 0.3.1", shell_output("#{bin}/router-dash --version")
  end
end
