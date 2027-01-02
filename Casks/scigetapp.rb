cask "scigetapp" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "a2914dc6340efcc2471a6206791d76996e79966368ac12935b37e7609baf74de",
         intel: "cedc9ff1579078a31565f6c7d559fff4c1b3523d4039bcfe9356cd2ee6942175"

  url "https://github.com/scigetorg/neurodesk-app/releases/download/v#{version}/ScigetApp-Setup-macOS-#{arch}.dmg"
  name "Sciget App"
  desc "Desktop application for scientific computing"
  homepage "https://sciget.org/"

  auto_updates true
  depends_on macos: :monterey

  app "ScigetApp.app"

  zap trash: [
    "~/Library/Application Support/neurodeskapp",
    "~/Library/Caches/org.neurodesk.neurodeskapp*",
    "~/Library/Logs/neurodeskapp",
    "~/Library/Preferences/org.neurodesk.neurodeskapp.plist",
    "~/Library/Saved Application State/org.neurodesk.neurodeskapp.savedState",
  ]
end
