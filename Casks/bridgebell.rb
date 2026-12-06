cask "bridgebell" do
  version "1.0.1"
  sha256 "30bb76c902a7352f26a9b4583b8e618d5221d8a5d1ab922107d7eaaf3ae9d308"

  url "https://github.com/bogdanvelesca/bridgebell-protocol/releases/download/v#{version}/BridgeBell-macOS-#{version}.dmg"
  name "BridgeBell"
  desc "Zero-server, E2E-encrypted Mac companion for BridgeBell on iPhone (Claude Code, Codex, MCP)"
  homepage "https://bridgebell.app"

  depends_on macos: ">= :sonoma"

  app "BridgeBell.app"

  zap trash: [
    "~/Library/Application Support/VoiceNotify",
    "~/Library/Preferences/com.velesca.voicenotify.plist",
  ]
end
