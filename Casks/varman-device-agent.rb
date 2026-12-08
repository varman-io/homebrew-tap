cask "varman-device-agent" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "a612a7fa27a4a87f5c21ad79620a05c0d8b9d0a5bb6a21b9b2247b0d63db34a4",
         intel: "361d472b8fb90c70d6894b72d5ce49aa1895055915540a3823c7cd12d12b90fa"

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
