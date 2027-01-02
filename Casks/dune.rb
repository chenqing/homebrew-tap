cask "dune" do
  version "2.14.0"
  sha256 "34c55ccb3d2fdf478919395191cc73dc99a7a93bd21f20ef10eb53f97d06aaf2"

  url "https://github.com/chenqing/DUNE/releases/download/v#{version}/DUNE-#{version}-universal.dmg"
  name "DUNE"
  desc "Menu bar monitor for coding agent quotas and tasks"
  homepage "https://github.com/chenqing/DUNE/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "DUNE.app"
end
