cask "pagie" do
  version "0.33.119,230"
  sha256 "e29a3f97549e053b7a87ffbd2eb4231c1b00712e71a246fc774dd55e40501ffc"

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
