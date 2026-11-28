# Written by update.sh from the checksums of the v1.5.0 release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.5.0/velo-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "98203190edd46866f2b95f5a9fe620a7ae388aea0dd240cc69b152b483c43a93"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.5.0/velo-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "c660ccf06751cf7a076610291bf907f8a6429f776f50b1f63df7055b1e3ada1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.5.0/velo-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7816f997540fbb74e116f42b95523d26346f6f39e58817e059cea087b12a81c"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.5.0/velo-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0534ca611f37306da4fb0ec22a5e077ea6238eb034c2b33c4d311cf389e0fb0"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
