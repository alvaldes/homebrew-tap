# Written by update.sh from the checksums of the v1.6.1 release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.1/velo-v1.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "eb1635f4c4dffb6f65798f402332e8e3df7f54a10230ebb658ce1eef37d723a0"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.1/velo-v1.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "b84b6270e8dd707cc133c7531a49e894209a6f83abe000b5d9cd69b5554ff0de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.1/velo-v1.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23f54dbff8202bfbc49e471097a4a0f0616fade552b4f56c339ef43b5d59855f"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.1/velo-v1.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49eb0e1da2e3e73c90ace0baa423bf3b434256726505902fc7790a7d1d70e9ee"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
