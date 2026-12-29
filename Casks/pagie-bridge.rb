cask "pagie-bridge" do
  version "0.33.119,230"
  sha256 "64f09cd7b9673490aa69cb07c06496276754a9bb1e0b7a7316a234e225197c20"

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
