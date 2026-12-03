class RouterDash < Formula
  desc "Terminal dashboard for the home router"
  homepage "https://github.com/hkrobotics/homebrew-tap"
  url "https://github.com/hkrobotics/homebrew-tap/releases/download/router-dash-v0.4.0/router-dash-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "3cf307d9bcfc757ff3e6198cf156052cb35b85ca2bc2a46f1da51e6f2a9767d5"
  version "0.4.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "router-dash"
  end

  test do
    assert_match "router-dash 0.4.0", shell_output("#{bin}/router-dash --version")
  end
end
