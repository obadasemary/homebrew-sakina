cask "sakina" do
  version "0.1.6"
  sha256 "e6b901a331e9340f518d31ee9fa1729f2542ee82e538b90c4e9027878885adc7"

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
