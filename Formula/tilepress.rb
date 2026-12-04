class Tilepress < Formula
  desc "EPUB optimizer for the CrossInk firmware on a BOOX Picco"
  homepage "https://github.com/benweidig/tilepress"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    on_intel do
      url "https://github.com/benweidig/tilepress/releases/download/v0.1.0/tilepress-0.1.0_darwin_amd64.tar.gz"
      sha256 "d999d344c3f539438ca4f31fb31b008c0f4d7d9ba4af6ee3ab339bcfdb1bf07b"
    end

    on_arm do
      url "https://github.com/benweidig/tilepress/releases/download/v0.1.0/tilepress-0.1.0_darwin_arm64.tar.gz"
      sha256 "a7ef6ad5f2a9b00fcddcc8df0838b21c74e406cade4ebd7dcccbcf7b60851a20"
    end
  end

  def install
    bin.install "tilepress"
  end

  test do
    system "#{bin}/tilepress", "--version"
  end
end
