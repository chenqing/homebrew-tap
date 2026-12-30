cask "pagie" do
  version "0.33.122,233"
  sha256 "2e5d15181408012ae8a11b325fb9e1644c63ebd3930a09ea2be534fe0fe8c732"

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
