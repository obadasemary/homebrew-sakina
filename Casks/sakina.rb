cask "sakina" do
  version "0.1.0"
  sha256 "8673fba4ac2fe2a063f890cdbe0796b3bbd0d61cb654accf2a8caf0c9680d723"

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
