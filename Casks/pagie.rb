cask "pagie" do
  version "0.33.114,225"
  sha256 "332c75cf8347f7ca978d4e87edeff4db087705452e534aa5f975a90bb2e6d8d8"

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
