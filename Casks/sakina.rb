cask "sakina" do
  version "0.1.4"
  sha256 "529fee345d939f7207ee83519db9cce6279c456d53c43ec440b77004fa335875"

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
