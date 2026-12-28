cask "sakina" do
  version "0.1.5"
  sha256 "54a1cc7308d071e5c6b6ac9464bbb9d4ef857d19126cbe4bd64455a7e9fce629"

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
