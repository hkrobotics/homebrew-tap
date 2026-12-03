class RouterDash < Formula
  desc "Terminal dashboard for the home router"
  homepage "https://github.com/hkrobotics/homebrew-tap"
  url "https://github.com/hkrobotics/homebrew-tap/releases/download/router-dash-v0.4.2/router-dash-0.4.2-aarch64-apple-darwin.tar.gz"
  sha256 "8ee47a45cd4e5753b1ef9505a8e4c4c753c3311a481095bd6e1d522bd2860ba0"
  version "0.4.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "router-dash"
  end

  test do
    assert_match "router-dash 0.4.2", shell_output("#{bin}/router-dash --version")
  end
end
