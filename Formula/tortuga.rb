class Tortuga < Formula
  desc "CLI tool for fetching/pushing/rebasing multiple git repositories at once"
  homepage "https://github.com/benweidig/tortuga"
  license "MIT"
  version "3.0.2"

  depends_on "git"

  on_macos do
    on_intel do
      url "https://github.com/benweidig/tortuga/releases/download/v3.0.2/tortuga-3.0.2_darwin_amd64.tar.gz"
      sha256 "1a8207fb595fa89dc7ad1fafa648c31897b0460c75b9fc13c982470d7d06a025"
    end

    on_arm do
      url "https://github.com/benweidig/tortuga/releases/download/v3.0.2/tortuga-3.0.2_darwin_arm64.tar.gz"
      sha256 "9f586f554433737db93098e475a610b8cdceefe305a870e4145e6074b90c33f8"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    system "#{bin}/tt", "--version"
  end
end
