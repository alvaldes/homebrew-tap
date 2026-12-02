cask "netty" do
  version "1.2.0"
  sha256 "6a8ddf59ad4ba5d98179c70fa0d629988abb21efc526c5adc50e2cde247a96bd"

  url "https://github.com/alvaldes/netty/releases/download/v#{version}/Netty.dmg"
  name "Netty"
  desc "Menu bar app that shows whether your internet connection really works"
  homepage "https://alvaldes.github.io/netty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Netty.app"

  zap trash: [
    "~/Library/Application Support/Netty",
    "~/Library/Caches/com.alvaldes.netty",
    "~/Library/HTTPStorages/com.alvaldes.netty",
    "~/Library/Preferences/com.alvaldes.netty.plist",
  ]
end
