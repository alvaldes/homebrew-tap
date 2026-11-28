# Written by update.sh from the checksums of the v1.4.0 release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.4.0/velo-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "189a5e7802da8cc4cdc8fe15e9c2b6a4a006ff1ed789dba35b1903725fa5f2a3"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.4.0/velo-v1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "04860bea0a655e726ac88b304f1f4a4fb7f00b84d15972c60996b59117378750"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.4.0/velo-v1.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "690acd118a5d71fa40efa76ee2a8a8ce483c8ec4d649618b3c6a76875d243ba4"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.4.0/velo-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e7b5b0b70aa75e230cb009f637cdac0d7721a2c887eacd01aa7228427d11880"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
