cask "pagie-bridge" do
  version "0.33.116,227"
  sha256 "4c91c634906549f18dc0049d74acd731423406a2ece6b599c39b6aeef0a4d508"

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
