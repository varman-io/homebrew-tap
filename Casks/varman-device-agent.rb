cask "varman-device-agent" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "093ef84c148b67c3c231fac27819d51bb6bf8a6599448e953313c4982fcdda13",
         intel: "d85f715020ad82a5640800846497ac01b9a8fa566d3168e730ca06ec5e5d2f7d"

  url "https://github.com/varman-io/device-agent/releases/download/v#{version}/Varman-Device-Agent-#{version}-#{arch}.dmg"
  name "Varman Device Agent"
  desc "Endpoint compliance agent for Varman"
  homepage "https://varman.io/"

  app "Varman Device Agent.app"

  zap trash: [
    "~/Library/Application Support/Varman Device Agent",
    "~/Library/Preferences/io.varman.device-agent.plist",
  ]

  caveats <<~EOS
    Varman Device Agent is not notarized yet. On first launch, if macOS says it
    cannot verify the app, open System Settings > Privacy & Security and click
    Open Anyway.
  EOS
end
