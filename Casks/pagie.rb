cask "pagie" do
  version "0.33.117,228"
  sha256 "95932158d6e3fb653844e49f0b47259818f5627c0efd2e5eb0c949520f3758a2"

  url "https://dl.pagie.app/Pagie-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "Pagie"
  desc "Reader for books and saved articles with highlights and notes"
  homepage "https://pagie.app/"

  livecheck do
    url "https://dl.pagie.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pagie.app"
end
