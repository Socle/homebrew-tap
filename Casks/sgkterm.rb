cask "sgkterm" do
  version "0.13.0"
  sha256 "9c027b6cf44c897e726e1a70fc42e36ef5cbe3ec7831c0b147d0a8eab5c2400b"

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
