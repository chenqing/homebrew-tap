cask "pagie-bridge" do
  version "0.33.123,234"
  sha256 "9f6bb23a95bdc5a8ee0a555be22e70cbb675ba8ad35b65d2f5fe7802725c7b9c"

  url "https://dl.pagie.app/Pagie-Bridge-#{version.csv.first}-#{version.csv.second}-arm64.zip?release=#{version.csv.second}"
  name "Pagie Bridge"
  desc "Connects Chrome and the web reader to local reading assistants"
  homepage "https://pagie.app/en/guide/#cli"

  livecheck do
    url "https://dl.pagie.app/appcast.xml"
    strategy :sparkle
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  binary "Pagie-Bridge-#{version.csv.first}-#{version.csv.second}/pagie-bridge"
end
