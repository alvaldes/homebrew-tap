# Written by update.sh from the checksums of the v1.3.0 release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.3.0/velo-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3eab49357aac803d40ebcfd1c6fba0fb3d7725c4f53c46212e029132071879f"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.3.0/velo-v1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "908792f678f77f0f512b104b5bbffedd39c8fd00a4de0e54cf6335ea47871492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.3.0/velo-v1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69aaafa881c917519ca24c66f65bdfea79b17c7bd13bea7d312bff14ea6c9331"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.3.0/velo-v1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f0e6f2e3b8ff13e543aaf360e7720739dad8b81567fc59ddf5545a123394235"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
