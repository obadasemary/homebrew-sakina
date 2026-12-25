cask "sakina" do
  version "0.1.1"
  sha256 "4e016356850200c21e1995113148d3a35d74d6b51049ec10ce42b7d553573343"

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
