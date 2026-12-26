cask "pagie" do
  version "0.33.108,219"
  sha256 "067bc3f93eb729d9c65aa3800798cf623acd1cef7e90410bb4d34c2d1d867946"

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
