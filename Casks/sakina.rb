cask "sakina" do
  version "0.1.2"
  sha256 "0e27dccea55085711bf0634bafbfb18e919e2f14250401b8f3a93afc74a49f05"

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
