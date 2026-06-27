class Tortuga < Formula
  desc "CLI tool for fetching/pushing/rebasing multiple git repositories at once"
  homepage "https://github.com/benweidig/tortuga"
  license "MIT"
  version "3.0.3"

  depends_on "git"

  on_macos do
    on_intel do
      url "https://github.com/benweidig/tortuga/releases/download/v3.0.3/tortuga-3.0.3_darwin_amd64.tar.gz"
      sha256 "37659218f73d5340851b9577632fbea892ea00b5c20bb500c8be43e50c763538"
    end

    on_arm do
      url "https://github.com/benweidig/tortuga/releases/download/v3.0.3/tortuga-3.0.3_darwin_arm64.tar.gz"
      sha256 "d754e182423ef857b1a9bacd22fe7854733081fc693f8fc69acc6694dfc2b887"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    system "#{bin}/tt", "--version"
  end
end
