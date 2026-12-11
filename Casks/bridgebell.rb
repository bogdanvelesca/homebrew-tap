cask "bridgebell" do
  version "1.1.2"
  sha256 "a4bddd360050be8ffc2d8c79f46929ea5e7e172d13816e8c2ee14ea20349d777"

  url "https://github.com/bogdanvelesca/bridgebell-protocol/releases/download/v#{version}/BridgeBell-macOS-#{version}.dmg",
      verified: "github.com/bogdanvelesca/bridgebell-protocol/"
  name "BridgeBell"
  desc "Zero-server iPhone companion for local MCP coding agents"
  homepage "https://bridgebell.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "BridgeBell.app"

  zap trash: [
    "~/Library/Application Support/VoiceNotify",
    "~/Library/Preferences/com.velesca.voicenotify.plist",
  ]
end
