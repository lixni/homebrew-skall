class Skall < Formula
  desc "Minimal Bash-first, token-disciplined coding agent harness"
  homepage "https://skall.dev/"
  url "https://github.com/lixni/homebrew-skall/releases/download/v0.1.0/skall-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "6b0885b14e450563f2e195fcbcccefab1cb59ac5431316f4d32066063fe626bd"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "skall"
    pkgshare.install "THIRD-PARTY-NOTICES.txt", "RUST-COPYRIGHT.html"
  end

  test do
    assert_match "skall #{version}", shell_output("#{bin}/skall --version")
  end
end
