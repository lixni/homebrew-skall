class Skall < Formula
  desc "Minimal Bash-first, token-disciplined coding agent harness"
  homepage "https://skall.dev/"
  url "https://github.com/lixni/homebrew-skall/releases/download/v0.1.2/skall-0.1.2-macos-arm64.tar.gz"
  version "0.1.2"
  sha256 "689dbf0238e9aed8c03ac15d8a143e1e831e92406659c70ab5b94929f6284a66"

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
