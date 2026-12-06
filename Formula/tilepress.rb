class Tilepress < Formula
  desc "EPUB optimizer for the CrossInk firmware on a BOOX Picco"
  homepage "https://github.com/benweidig/tilepress"
  license "Apache-2.0"
  version "0.1.1"

  on_macos do
    on_intel do
      url "https://github.com/benweidig/tilepress/releases/download/v0.1.1/tilepress-0.1.1_darwin_amd64.tar.gz"
      sha256 "7a8b71a3e23d57091ace43efa9948582629c85bed6a9609665d8d9272d1f017d"
    end

    on_arm do
      url "https://github.com/benweidig/tilepress/releases/download/v0.1.1/tilepress-0.1.1_darwin_arm64.tar.gz"
      sha256 "f9113c38849d3b146a9e84269dc3a6349b79f08b4d9972a84ed32c4736466076"
    end
  end

  def install
    bin.install "tilepress"
  end

  test do
    system "#{bin}/tilepress", "--version"
  end
end
