class Skall < Formula
  desc "Minimal Bash-first, token-disciplined coding agent harness"
  homepage "https://skall.dev/"
  url "https://github.com/lixni/homebrew-skall/releases/download/v0.1.3/skall-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "d3e05051e8be61dd29541b9193cfe78fec864e58769acf740fde1d1ec1e38638"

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
