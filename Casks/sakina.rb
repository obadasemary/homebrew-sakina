cask "sakina" do
  version "0.1.3"
  sha256 "37ca8642e31cc89fb67cb627a7843009cee6a48385b6a9dc6a04ae5f49c66336"

  url "https://github.com/obadasemary/sakina/releases/download/v#{version}/Sakina.dmg"
  name "Sakina"
  desc "Prayer times, adhan, adhkar and media controls in the notch"
  homepage "https://github.com/obadasemary/sakina"

  livecheck do
    url "https://obadasemary.github.io/sakina/appcast.xml"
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
