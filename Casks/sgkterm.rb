cask "sgkterm" do
  version "0.2.0"
  sha256 "a6ba0c757c5756e429a2c5bf19bab6174ec76c39e544d79d404e4d346629719a"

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
