cask "sgkterm" do
  version "0.9.0"
  sha256 "1237226965e25ced31a9380e37a0b1aec50636f9b3760f938435439dec858c9c"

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
