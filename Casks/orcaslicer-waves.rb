cask "orcaslicer-waves" do
  version "2.5.3"
  sha256 "65b0b17052ae8a072fb634d62b8afa0458869b6ebaa5540d10f7ab04c5a0bec6"

  url "https://github.com/bbrinkerhoff/homebrew-private/releases/download/orcaslicer-waves-#{version}/OrcaSlicer-Waves-#{version}-arm64.dmg"

  name "OrcaSlicer Waves"
  desc "OrcaSlicer with wave-overhang printing for support-free overhangs"
  homepage "https://github.com/bbrinkerhoff/OrcaSlicer-Waves"

  depends_on arch: :arm64

  app "OrcaSlicer Waves.app"

  zap trash: [
    "~/Library/Application Support/OrcaSlicerWaveOverhangs",
    "~/Library/Preferences/com.orcaslicer.OrcaSlicerWaves.plist",
    "~/Library/Saved Application State/com.orcaslicer.OrcaSlicerWaves.savedState",
  ]
end
