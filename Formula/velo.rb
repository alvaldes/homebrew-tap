# Written by update.sh from the checksums of the v1.6.0 release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.0/velo-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "015a7dc12ddc1dc40c96986f6b06747944ecaa109989f44f27d1721132c673c6"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.0/velo-v1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "e49c17d2e942edb7658289e69b3e4d26e27254881b13f687ee8a133319615455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.0/velo-v1.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5639df69234af120a40d14bbaf4eaff26686057cd7a0883aa7c4a7078febb023"
    end
    on_intel do
      url "https://github.com/alvaldes/velo/releases/download/v1.6.0/velo-v1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "591ea50bfc21febcb54bb6e008972dd89c07b93170bfc7b600994f3f6a784e4a"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
