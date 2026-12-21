class Skall < Formula
  desc "Minimal Bash-first, token-disciplined coding agent harness"
  homepage "https://skall.dev/"
  url "https://github.com/lixni/homebrew-skall/releases/download/v0.1.6/skall-0.1.6-macos-arm64.tar.gz"
  version "0.1.6"
  sha256 "858590a9e2437169e888a1925a28e74b6795111450a4de7ebbb8c98edac46805"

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
