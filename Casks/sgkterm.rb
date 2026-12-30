cask "sgkterm" do
  version "0.12.0"
  sha256 "fd0b8d6874d4e1b11a2c83db3c3f03a02d2c7527b8cbc7cfcce1c0c1f8dc21d9"

  url "https://github.com/Socle/sgkterm/releases/download/v#{version}/SGKterm-#{version}.dmg",
      verified: "github.com/Socle/sgkterm/"
  name "SGKterm"
  desc "SSH client centred on Kerberos and many servers"
  homepage "https://github.com/Socle/sgkterm"

  livecheck do
    url "https://github.com/Socle/sgkterm/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SGKterm.app"

  uninstall quit: "com.sgkterm.desktop"

  zap trash: [
    "~/Library/Application Support/SGKterm",
    "~/Library/Caches/com.sgkterm.desktop",
    "~/Library/HTTPStorages/com.sgkterm.desktop",
    "~/Library/HTTPStorages/com.sgkterm.desktop.binarycookies",
    "~/Library/Logs/SGKterm",
    "~/Library/Preferences/com.sgkterm.desktop.plist",
  ]
end
