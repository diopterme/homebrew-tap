class Gpstag < Formula
  desc "Add GPS to photos and videos from Dawarich or GPX tracks"
  homepage "https://github.com/diopterme/gpstag"
  version "0.1.0"
  license "MIT"

  depends_on "exiftool"

  on_macos do
    on_arm do
      url "https://github.com/diopterme/gpstag/releases/download/v0.1.0/gpstag-macos-apple-silicon.tar.gz"
      sha256 "9704a6b5496b18dc0ba7160a994bfeb9c25e8ccae7bc2fcf11125dc5cb7f7e0c"
    end
    on_intel do
      url "https://github.com/diopterme/gpstag/releases/download/v0.1.0/gpstag-macos-intel.tar.gz"
      sha256 "9bcbd85a18bbeb09ff72eb682c24618546884bd376830a78c6c0ff4140ba2b39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diopterme/gpstag/releases/download/v0.1.0/gpstag-linux-arm64.tar.gz"
      sha256 "e6f62037d6108f0e4480fc702fd0d7a52dbf8d013588add2c599a978d8e77cad"
    end
    on_intel do
      url "https://github.com/diopterme/gpstag/releases/download/v0.1.0/gpstag-linux-x64.tar.gz"
      sha256 "c66cf974c1c7e465a151dc8424e1138bff5dce450fe40fe54fa8e62b50600aa0"
    end
  end

  def install
    bin.install "gpstag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpstag --version")
  end
end
