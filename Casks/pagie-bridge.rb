cask "pagie-bridge" do
  version "0.33.107,218"
  sha256 "79450d439402bd1d5ce5c22a0359c885709b2ac5a26e475485d946b77dd913ac"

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
