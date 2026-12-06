cask "sgkterm" do
  version "0.5.0"
  sha256 "0edeec68637b631dd631998b3ca3ad856e46935ff74ca9ffac138e20197ed36b"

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
