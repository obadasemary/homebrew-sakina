cask "sakina" do
  version "0.1.8"
  sha256 "81df5401456229f57936266ed266e0105cd13803596d73595a5c9532db9c67d4"

  url "https://github.com/obadasemary/Sakina/releases/download/v#{version}/Sakina.dmg"
  name "Sakina"
  desc "Prayer times, adhan, adhkar and media controls in the notch"
  homepage "https://github.com/obadasemary/Sakina"

  livecheck do
    url "https://obadasemary.github.io/Sakina/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sakina.app"

  uninstall quit: "io.github.obadasemary.sakina"

  zap trash: [
    "~/Library/Application Scripts/io.github.obadasemary.sakina",
    "~/Library/Containers/io.github.obadasemary.sakina",
  ]
end
