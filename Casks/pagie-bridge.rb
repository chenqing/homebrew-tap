cask "pagie-bridge" do
  version "0.33.110,221"
  sha256 "c16da80eefa56838d4d88852b5d2d97e98276d10f2a58be4cb27d7f089c0cad8"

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
