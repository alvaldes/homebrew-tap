#!/bin/sh
# Writes Formula/velo.rb for the latest velo release that has all four
# archives and their checksums published. Run by the workflow on a schedule,
# or by hand; it changes nothing when the formula is already current.
#
#   ./update.sh            the latest release
#   ./update.sh v0.46.1    that tag

set -eu

REPO="alvaldes/velo"
TARGETS="aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-gnu x86_64-unknown-linux-gnu"

fail() {
  echo "update: $1" >&2
  exit 1
}

cd "$(dirname "$0")"

# GitHub answers a 5xx, times out or refuses the connection now and then.
# curl's --retry covers those (408/429 too; --retry-connrefused adds the
# refused connection) but not a 404, which is a real answer.
get() {
  curl --retry 3 --retry-delay 5 --retry-connrefused "$@"
}

if [ $# -ge 1 ]; then
  tag=$1
  explicit=yes
else
  explicit=no
  url=$(get -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest") ||
    fail "could not reach github.com"
  tag=${url##*/}
fi
case "$tag" in
  v[0-9]*) ;;
  *) fail "'$tag' is not a release tag" ;;
esac

# The checksum of each archive, as CI published it beside the archive. A
# release still being built is missing some (a 404): stop without touching
# anything. Any other failure is an error. sum_of returns 3 for a 404.
body=$(mktemp)
trap 'rm -f "$body"' EXIT

sum_of() {
  status=$(get -sSL -o "$body" -w '%{http_code}' "https://github.com/$REPO/releases/download/$tag/velo-$tag-$1.tar.gz.sha256") ||
    fail "could not download the checksum for $1 of $tag"
  case "$status" in
    200) ;;
    404) exit 3 ;;
    *) fail "the checksum for $1 of $tag answered HTTP $status" ;;
  esac
  line=$(head -n 1 "$body")
  sum=${line%% *}
  [ ${#sum} -eq 64 ] || fail "the checksum for $1 is not a sha256"
  echo "$sum"
}

for target in $TARGETS; do
  rc=0
  sum=$(sum_of "$target") || rc=$?
  if [ "$rc" -eq 3 ]; then
    # The latest release is still being built: a later run picks it up.
    # A tag given by hand has to exist, so that one stays an error.
    [ "$explicit" = yes ] && fail "$tag has no checksum for $target"
    echo "update: $tag has no checksum for $target yet; the formula stays as it is"
    exit 0
  fi
  [ "$rc" -eq 0 ] || exit "$rc"
  case "$target" in
    aarch64-apple-darwin) mac_arm=$sum ;;
    x86_64-apple-darwin) mac_intel=$sum ;;
    aarch64-unknown-linux-gnu) linux_arm=$sum ;;
    x86_64-unknown-linux-gnu) linux_intel=$sum ;;
  esac
done

base="https://github.com/$REPO/releases/download/$tag/velo-$tag"

mkdir -p Formula
cat >Formula/velo.rb.new <<FORMULA
# Written by update.sh from the checksums of the $tag release. Do not edit
# by hand: the next release overwrites it.
class Velo < Formula
  desc "Terminal music player in one binary: gapless, radio, no daemon"
  homepage "https://alvaldes.github.io/velo/"
  license "MIT"

  on_macos do
    on_arm do
      url "$base-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$base-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "velo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velo --version")
  end
end
FORMULA
mv Formula/velo.rb.new Formula/velo.rb
echo "update: Formula/velo.rb is at $tag"
