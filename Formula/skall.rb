class Skall < Formula
  desc "Minimal Bash-first, token-disciplined coding agent harness"
  homepage "https://skall.dev/"
  url "https://github.com/lixni/homebrew-skall/releases/download/v0.1.1/skall-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "fb1252bea3b3631706bcc45e3956c82599dcb6af5b8fcd8d319eccc247bb19fc"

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
